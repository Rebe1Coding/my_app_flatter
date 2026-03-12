import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/nav_bar.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_card.dart';

class PricingPage extends StatelessWidget {
  const PricingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            toolbarHeight: 64,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            forceElevated: true,
            automaticallyImplyLeading: false,
            flexibleSpace: WhirlNavBar(currentRoute: AppRoutes.pricing),
          ),
          SliverToBoxAdapter(
            child: LayoutBuilder(builder: (context, constraints) {
              final maxWidth = constraints.maxWidth;
              final pad = maxWidth > 1200 ? (maxWidth - 1200) / 2 : 40.0;
              final isDesktop = maxWidth > 800;

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: pad, vertical: 80),
                child: Column(
                  children: [
                    Text(
                      'Simple, transparent pricing.',
                      style: Theme.of(context).textTheme.displayMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Choose the plan that works best for you and your team.',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 60),
                    isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Expanded(child: _PricingCard(title: 'Starter', price: '\$9', period: '/month', description: 'Perfect for individuals and small teams getting started.', features: ['Up to 5 automations', '100 tasks/month', 'Basic analytics', 'Email support'], isHighlighted: false)),
                              SizedBox(width: 24),
                              Expanded(child: _PricingCard(title: 'Pro', price: '\$29', period: '/month', description: 'For growing teams that need more power and flexibility.', features: ['Unlimited automations', '10,000 tasks/month', 'Advanced analytics', 'Priority support', 'API access'], isHighlighted: true)),
                              SizedBox(width: 24),
                              Expanded(child: _PricingCard(title: 'Enterprise', price: 'Custom', period: '', description: 'For large organizations with custom requirements.', features: ['Everything in Pro', 'Custom integrations', 'Dedicated support', 'SLA guarantee', 'SSO / SAML'], isHighlighted: false)),
                            ],
                          )
                        : Column(
                            children: const [
                              _PricingCard(title: 'Starter', price: '\$9', period: '/month', description: 'Perfect for individuals and small teams getting started.', features: ['Up to 5 automations', '100 tasks/month', 'Basic analytics', 'Email support'], isHighlighted: false),
                              SizedBox(height: 24),
                              _PricingCard(title: 'Pro', price: '\$29', period: '/month', description: 'For growing teams that need more power and flexibility.', features: ['Unlimited automations', '10,000 tasks/month', 'Advanced analytics', 'Priority support', 'API access'], isHighlighted: true),
                              SizedBox(height: 24),
                              _PricingCard(title: 'Enterprise', price: 'Custom', period: '', description: 'For large organizations with custom requirements.', features: ['Everything in Pro', 'Custom integrations', 'Dedicated support', 'SLA guarantee', 'SSO / SAML'], isHighlighted: false),
                            ],
                          ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════

class _PricingCard extends StatelessWidget {
  final String title;
  final String price;
  final String period;
  final String description;
  final List<String> features;
  final bool isHighlighted;

  const _PricingCard({
    required this.title,
    required this.price,
    required this.period,
    required this.description,
    required this.features,
    required this.isHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedHoverCard(
      backgroundColor: isHighlighted ? AppColors.primary : AppColors.white,
      borderRadius: 16,
      padding: const EdgeInsets.all(32),
      hoverElevation: 16,
      defaultElevation: isHighlighted ? 8 : 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: isHighlighted ? Colors.white : AppColors.textDark)),
          const SizedBox(height: 16),
          RichText(
            text: TextSpan(children: [
              TextSpan(text: price, style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800, color: isHighlighted ? Colors.white : AppColors.textDark)),
              TextSpan(text: period, style: TextStyle(fontSize: 16, color: isHighlighted ? Colors.white70 : AppColors.textGray)),
            ]),
          ),
          const SizedBox(height: 12),
          Text(description, style: TextStyle(fontSize: 14, color: isHighlighted ? Colors.white70 : AppColors.textGray, height: 1.5)),
          const SizedBox(height: 28),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(children: [
              Icon(Icons.check_circle_outline, size: 18, color: isHighlighted ? Colors.white70 : AppColors.primary),
              const SizedBox(width: 10),
              Expanded(child: Text(f, style: TextStyle(fontSize: 14, color: isHighlighted ? Colors.white : AppColors.textGray))),
            ]),
          )),
          const SizedBox(height: 32),
          _AnimatedPurchaseButton(isHighlighted: isHighlighted),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// Анимированная кнопка: idle → loading → flip → success → idle
// ════════════════════════════════════════════════════════════════════════════

enum _Phase { idle, loading, flipping, success }

class _AnimatedPurchaseButton extends StatefulWidget {
  final bool isHighlighted;
  const _AnimatedPurchaseButton({required this.isHighlighted});

  @override
  State<_AnimatedPurchaseButton> createState() => _AnimatedPurchaseButtonState();
}

class _AnimatedPurchaseButtonState extends State<_AnimatedPurchaseButton>
    with TickerProviderStateMixin {

  _Phase _phase = _Phase.idle;

  // Контроллер флипа (вертикальный переворот, ось X)
  late AnimationController _flipCtrl;
  late Animation<double> _flipAnim;

  // Контроллер рисования галочки
  late AnimationController _checkCtrl;
  late Animation<double> _checkAnim;

  @override
  void initState() {
    super.initState();

    _flipCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    // Угол идёт от 0 до π (полный переворот по оси X)
    _flipAnim = Tween<double>(begin: 0, end: math.pi)
        .animate(CurvedAnimation(parent: _flipCtrl, curve: Curves.easeInOutCubic));

    _checkCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _checkAnim = CurvedAnimation(parent: _checkCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _flipCtrl.dispose();
    _checkCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (_phase != _Phase.idle) return;

    // 1. Показываем спиннер
    setState(() => _phase = _Phase.loading);
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    // 2. Запускаем переворот
    setState(() => _phase = _Phase.flipping);
    _flipCtrl.forward(from: 0);

    // 3. Ждём первой половины флипа (кнопка «улетает»)
    await Future.delayed(_flipCtrl.duration! ~/ 2);
    if (!mounted) return;

    // 4. На пике переворота (угол = π/2) меняем содержимое
    setState(() => _phase = _Phase.success);

    // 5. Ждём второй половины флипа (кнопка «прилетает»)
    await Future.delayed(_flipCtrl.duration! ~/ 2);
    if (!mounted) return;

    // 6. Рисуем галочку
    _checkCtrl.forward(from: 0);
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    // 7. Сброс
    _flipCtrl.reset();
    _checkCtrl.reset();
    setState(() => _phase = _Phase.idle);
  }

  Color get _bg => widget.isHighlighted ? Colors.white : AppColors.primary;
  Color get _fg => widget.isHighlighted ? AppColors.primary : Colors.white;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: MouseRegion(
        cursor: _phase == _Phase.idle
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: AnimatedBuilder(
          animation: _flipAnim,
          builder: (context, child) {
            // Вертикальный флип по оси X:
            //   angle 0     → кнопка горизонтальна (лицо)
            //   angle π/2   → кнопка превращается в тонкую линию (пик переворота)
            //   angle π     → кнопка горизонтальна (оборот, но scaleY инвертирован)
            //
            // Чтобы "оборот" выглядел нормально (не зеркально по Y),
            // применяем scaleY = cos(angle) — он сам меняет знак при пересечении π/2.
            final cosA = math.cos(_flipAnim.value);

            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002) // перспектива — делает 3D видимым
                ..scale(1.0, cosA.abs(), 1.0), // скрываем кнопку в момент пика
              child: Container(
                width: double.infinity,
                height: 48,
                decoration: BoxDecoration(
                  color: _bg,
                  borderRadius: BorderRadius.circular(8),
                  // Небольшая тень подчёркивает объём при перевороте
                  boxShadow: _phase == _Phase.flipping
                      ? [BoxShadow(color: Colors.black26, blurRadius: 8, offset: const Offset(0, 4))]
                      : [],
                ),
                child: Center(child: _buildContent()),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_phase) {
      case _Phase.idle:
        return Text(
          'Get Started',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: _fg),
        );

      case _Phase.loading:
      case _Phase.flipping:
        // Во время флипа отображаем спиннер (он «улетает» вместе с кнопкой)
        return SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(_fg),
          ),
        );

      case _Phase.success:
        // Галочка «прилетает» на обороте
        return AnimatedBuilder(
          animation: _checkAnim,
          builder: (_, __) => CustomPaint(
            size: const Size(28, 28),
            painter: _CheckPainter(progress: _checkAnim.value, color: _fg),
          ),
        );
    }
  }
}

// ════════════════════════════════════════════════════════════════════════════
// Рисованная галочка
// ════════════════════════════════════════════════════════════════════════════

class _CheckPainter extends CustomPainter {
  final double progress;
  final Color color;
  const _CheckPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    // Две точки галочки ✓
    final start = Offset(size.width * 0.15, size.height * 0.52);
    final mid   = Offset(size.width * 0.42, size.height * 0.75);
    final end   = Offset(size.width * 0.85, size.height * 0.25);

    final seg1 = (mid - start).distance;
    final seg2 = (end - mid).distance;
    final total = seg1 + seg2;
    final drawn = progress * total;

    final path = Path()..moveTo(start.dx, start.dy);

    if (drawn <= seg1) {
      final t = drawn / seg1;
      path.lineTo(start.dx + (mid.dx - start.dx) * t, start.dy + (mid.dy - start.dy) * t);
    } else {
      path.lineTo(mid.dx, mid.dy);
      final t2 = (drawn - seg1) / seg2;
      path.lineTo(mid.dx + (end.dx - mid.dx) * t2, mid.dy + (end.dy - mid.dy) * t2);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CheckPainter old) => old.progress != progress || old.color != color;
}