import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../../../../core/theme/app_theme.dart';

class TrustedSection extends StatefulWidget {
  const TrustedSection({super.key});

  @override
  State<TrustedSection> createState() => _TrustedSectionState();
}

class _TrustedSectionState extends State<TrustedSection>
    with SingleTickerProviderStateMixin {

  static const List<_CompanyData> _companies = [
    _CompanyData(name: 'Focusfox',  iconPath: 'assets/icons/focusfox_logo.png'),
    _CompanyData(name: 'NowInTech', iconPath: 'assets/icons/nowintech_logo.png'),
    _CompanyData(name: 'Optimer',   iconPath: 'assets/icons/optimer_logo.png'),
    _CompanyData(name: 'Carded',    iconPath: 'assets/icons/carded_logo.png'),
  ];

  static const double _itemWidth = 200.0;
  static const double _setWidth  = _itemWidth * 4; // 800px — один полный набор
  static const double _speed     = 50.0; // px/sec

  final _offsetNotifier = ValueNotifier<double>(0.0);

  late final Ticker _ticker;
  Duration _prev = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
  }

  void _onTick(Duration elapsed) {
    final dt = _prev == Duration.zero
        ? 0.0
        : (elapsed - _prev).inMicroseconds / 1e6;
    _prev = elapsed;

    // Оборачиваем ТОЛЬКО по длине одного набора (_setWidth = 800px).
    // Сброс с 800 → 0 абсолютно незаметен: следующий набор идентичен.
    _offsetNotifier.value = (_offsetNotifier.value + _speed * dt) % _setWidth;
  }

  @override
  void dispose() {
    _ticker.dispose();
    _offsetNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final maxWidth = constraints.maxWidth;
      final padding  = maxWidth > 1200 ? (maxWidth - 1200) / 2 : 40.0;

      // Сколько копий набора нужно, чтобы при любом offset
      // видимая область (шириной maxWidth) была полностью заполнена.
      //
      // В худшем случае offset ≈ _setWidth - 1:
      //   • первый набор сдвинут почти полностью влево
      //   • нам нужно ещё ceil(maxWidth / _setWidth) наборов справа
      //   • +1 — гарантированный «запас» справа
      final copiesNeeded = (maxWidth / _setWidth).ceil() + 2;

      // staticRow создаётся заново только при изменении ширины экрана
      // (внутри LayoutBuilder), а НЕ при каждом кадре.
      // ValueListenableBuilder получает его как неизменяемый child.
      final staticRow = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < copiesNeeded; i++)
            for (final c in _companies)
              SizedBox(width: _itemWidth, child: _LogoItem(data: c)),
        ],
      );

      return Container(
        color: AppColors.white,
        padding: EdgeInsets.symmetric(horizontal: padding, vertical: 32),
        child: Column(
          children: [
            const Divider(color: AppColors.border),
            const SizedBox(height: 24),
            Text(
              'Trusted by 50,000+ companies',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textLight,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              height: 52,
              child: ClipRect(
                child: ValueListenableBuilder<double>(
                  valueListenable: _offsetNotifier,
                  // child НЕ перестраивается при каждом изменении offset —
                  // перестраивается только Transform.translate.
                  child: staticRow,
                  builder: (context, offset, child) {
                    return Transform.translate(
                      offset: Offset(-offset, 0),
                      child: child,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Divider(color: AppColors.border),
          ],
        ),
      );
    });
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class _LogoItem extends StatefulWidget {
  final _CompanyData data;
  const _LogoItem({required this.data});

  @override
  State<_LogoItem> createState() => _LogoItemState();
}

class _LogoItemState extends State<_LogoItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: _hovered ? 1.0 : 0.45,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image(
              image: AssetImage(widget.data.iconPath),
              width: 32,
              height: 32,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.business, size: 28, color: AppColors.textLight,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              widget.data.name,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textGray,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompanyData {
  final String name;
  final String iconPath;
  const _CompanyData({required this.name, required this.iconPath});
}