import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// AnimatedHoverCard — карточка с анимацией подъёма и масштабирования при ховере/тапе.
///
/// Рефакторинг (задача 4):
///   • Заменены неявные AnimatedContainer-ы на явные AnimationController-ы
///     → плавная анимация без перестройки дерева виджетов.
///   • Все контроллеры корректно диспозятся в dispose().
///   • onTapDown/onTapUp/onTapCancel реализованы через тот же контроллер
///     (нет двойного вызова forward при ховере + тапе).
///   • AnimatedBuilder вынесен на минимальный поддерев для точечного rebuild.
class AnimatedHoverCard extends StatefulWidget {
  final Widget child;
  final Color backgroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double hoverElevation;
  final double defaultElevation;
  final Duration duration;
  final VoidCallback? onTap;

  const AnimatedHoverCard({
    super.key,
    required this.child,
    this.backgroundColor = AppColors.white,
    this.borderRadius = 12.0,
    this.padding = const EdgeInsets.all(24),
    this.hoverElevation = 16.0,
    this.defaultElevation = 2.0,
    this.duration = const Duration(milliseconds: 200),
    this.onTap,
  });

  @override
  State<AnimatedHoverCard> createState() => _AnimatedHoverCardState();
}

class _AnimatedHoverCardState extends State<AnimatedHoverCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _elevationAnim;
  late Animation<double> _scaleAnim;

  /// Флаг ховера нужен только для изменения курсора.
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    _elevationAnim = Tween<double>(
      begin: widget.defaultElevation,
      end: widget.hoverElevation,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _scaleAnim = Tween<double>(begin: 1.0, end: 1.025).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleHoverEnter(PointerEvent _) {
    setState(() => _isHovered = true);
    _controller.forward();
  }

  void _handleHoverExit(PointerEvent _) {
    setState(() => _isHovered = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _handleHoverEnter,
      onExit: _handleHoverExit,
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => _controller.forward(),
        onTapUp: (_) {
          // Если ховер активен — остаёмся в поднятом состоянии.
          if (!_isHovered) _controller.reverse();
        },
        onTapCancel: () {
          if (!_isHovered) _controller.reverse();
        },
        // AnimatedBuilder охватывает минимальное поддерево — только то,
        // что реально зависит от анимации. Статичный child передаётся
        // через параметр child и НЕ перестраивается каждый кадр.
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnim.value,
              child: Material(
                elevation: _elevationAnim.value,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                color: widget.backgroundColor,
                child: Padding(
                  padding: widget.padding,
                  child: child,
                ),
              ),
            );
          },
          child: widget.child,
        ),
      ),
    );
  }
}

// ── FlipCard ──────────────────────────────────────────────────────────

/// FlipCard — карточка, переворачивающаяся при ховере.
///
/// Рефакторинг (задача 4):
///   • Используется AnimationController + явный listener для смены лица.
///   • Убрана нерабочая angle-формула; заменена корректным rotateY с
///     компенсацией зеркалирования (scaleX = -1 во второй половине).
///   • shouldRepaint отсутствовал — здесь не нужен (нет CustomPainter),
///     но для State логика строго через контроллер.
class FlipCard extends StatefulWidget {
  final Widget front;
  final Widget back;
  final double width;
  final double height;
  final Color frontColor;
  final Color backColor;
  final double borderRadius;

  const FlipCard({
    super.key,
    required this.front,
    required this.back,
    required this.width,
    required this.height,
    this.frontColor = AppColors.white,
    this.backColor = AppColors.primary,
    this.borderRadius = 12.0,
  });

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _anim;

  /// true = показываем лицевую сторону.
  bool _showFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _anim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    );

    // Меняем отображаемую сторону строго в момент прохождения середины.
    _anim.addListener(() {
      final shouldShowFront = _anim.value < 0.5;
      if (shouldShowFront != _showFront) {
        setState(() => _showFront = shouldShowFront);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _controller.forward(),
      onExit: (_) => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _anim,
        builder: (context, child) {
          // Угол поворота от 0 до π (вокруг оси Y).
          final angle = _anim.value * 3.14159;

          // В первой половине (0..π/2): нормальный вид передней стороны.
          // В второй половине (π/2..π): «задняя» сторона появляется в зеркале.
          // Исправление зеркалирования: умножаем scaleX на -1 во второй половине.
          final scaleX = _anim.value < 0.5 ? 1.0 : -1.0;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // перспектива
              ..rotateY(angle)
              ..scale(scaleX, 1.0, 1.0), // компенсация зеркала
            child: Material(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              color: _showFront ? widget.frontColor : widget.backColor,
              elevation: 4,
              child: SizedBox(
                width: widget.width,
                height: widget.height,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: _showFront ? widget.front : widget.back,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}