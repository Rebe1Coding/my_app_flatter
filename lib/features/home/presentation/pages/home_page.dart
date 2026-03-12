import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/nav_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/trusted_section.dart';
import '../widgets/features_section.dart';
import '../widgets/care_section.dart';
import '../widgets/about_section.dart';
import '../widgets/cta_section.dart';
import '../widgets/tasks_section.dart';
import '../widgets/blog_section.dart';
import '../widgets/get_started_section.dart';
import '../widgets/footer_section.dart';

/// HomePage — основная страница лендинга.
/// Реализует «умный» навбар (Smart Navbar):
///   • скрывается при скролле вниз (если позиция скролла > 0)
///   • появляется при скролле вверх с любой позиции
///   • появляется при наведении мыши на верхние ~50px экрана
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  // ── Скролл ──────────────────────────────────────────────────────
  final ScrollController _scrollController = ScrollController();

  /// Позиция скролла на предыдущем тике — для определения направления.
  double _lastScrollOffset = 0;

  // ── Анимация навбара ─────────────────────────────────────────────
  late AnimationController _navController;

  /// Offset(0,0) = видим, Offset(0,-1) = скрыт за верхним краем экрана.
  late Animation<Offset> _navSlideAnim;

  /// Логическое состояние видимости навбара.
  bool _isNavVisible = true;

  /// Флаг: курсор находится в зоне ховера (верхние 50px).
  bool _isHoverZoneActive = false;

  // ── Константы ────────────────────────────────────────────────────

  /// Порог дельты скролла для смены состояния (защита от дёрганья).
  static const double _scrollThreshold = 4.0;

  /// Высота прозрачной зоны ховера над верхним краем экрана (px).
  static const double _hoverZoneHeight = 50.0;

  /// Высота навбара (совпадает с WhirlNavBar.preferredSize.height).
  static const double _navBarHeight = 64.0;

  @override
  void initState() {
    super.initState();

    // Контроллер анимации навбара: плавный слайд вверх/вниз.
    _navController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );

    // SlideTransition использует фракции собственного размера виджета.
    // Offset(0, -1) = сдвиг вверх на 100% высоты навбара (64px).
    _navSlideAnim = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -1),
    ).animate(
      CurvedAnimation(parent: _navController, curve: Curves.easeInOutCubic),
    );

    _scrollController.addListener(_onScroll);
  }

  // ── Обработчик скролла ───────────────────────────────────────────

  void _onScroll() {
    final current = _scrollController.offset;
    final delta = current - _lastScrollOffset;

    if (current <= 0) {
      // В самом верху — всегда показываем навбар.
      _setNavVisible(true);
    } else if (delta > _scrollThreshold && !_isHoverZoneActive) {
      // Скролл вниз, не в самом верху, курсор не в ховер-зоне → скрываем.
      _setNavVisible(false);
    } else if (delta < -_scrollThreshold) {
      // Скролл вверх → показываем.
      _setNavVisible(true);
    }

    _lastScrollOffset = current;
  }

  // ── Управление видимостью ────────────────────────────────────────

  void _setNavVisible(bool visible) {
    if (_isNavVisible == visible) return;
    setState(() => _isNavVisible = visible);
    // reverse() = возврат к Offset.zero (навбар выезжает вниз)
    // forward() = анимация к Offset(0,-1) (навбар уходит вверх)
    if (visible) {
      _navController.reverse();
    } else {
      _navController.forward();
    }
  }

  // ── Ховер-обработчики ────────────────────────────────────────────

  void _onHoverEnter(PointerEvent _) {
    _isHoverZoneActive = true;
    _setNavVisible(true);
  }

  void _onHoverExit(PointerEvent _) {
    _isHoverZoneActive = false;
  }

  @override
  void dispose() {
    // Всегда отписываемся от слушателей перед dispose.
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _navController.dispose();
    super.dispose();
  }

  // ── Сборка виджета ───────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ── Прокручиваемый контент ──────────────────────────────
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: const [
                // Резервируем место под навбар, чтобы контент не прятался
                // под ним при visible-состоянии.
                SizedBox(height: _navBarHeight),
                HeroSection(),
                TrustedSection(),
                FeaturesSection(),
                CareSection(),
                AboutSection(),
                CtaSection(),
                TasksSection(),
                BlogSection(),
                GetStartedSection(),
                FooterSection(),
              ],
            ),
          ),

          // ── «Умный» навбар ──────────────────────────────────────
          // Positioned + SlideTransition: навбар живёт поверх контента
          // и плавно скользит вверх/вниз в зависимости от скролла.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SlideTransition(
              position: _navSlideAnim,
              child: MouseRegion(
                // Ховер над самим навбаром фиксируем как «активную зону»,
                // чтобы скролл вниз не скрывал его под курсором пользователя.
                onEnter: _onHoverEnter,
                onExit: _onHoverExit,
                child: WhirlNavBar(currentRoute: AppRoutes.home),
              ),
            ),
          ),

          // ── Прозрачная ховер-зона: верхние 50px экрана ─────────
          // Показывается ТОЛЬКО когда навбар скрыт.
          // При наведении курсора навбар немедленно выезжает обратно.
          if (!_isNavVisible)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: _hoverZoneHeight,
              child: MouseRegion(
                cursor: MouseCursor.defer,
                onEnter: _onHoverEnter,
                onExit: _onHoverExit,
                child: const SizedBox.expand(),
              ),
            ),
        ],
      ),
    );
  }
}