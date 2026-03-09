import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/routes/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Configure the system UI for web desktop
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  runApp(const WhirlApp());
}

/// Root application widget.
/// Configures:
///   - MaterialApp with Material 3
///   - GoRouter for declarative navigation with animated transitions
///   - AppTheme for consistent design tokens
class WhirlApp extends StatelessWidget {
  const WhirlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // ── Metadata ─────────────────────────────────────────────────
      title: 'Whirl – Your everyday tasks, automated.',
      debugShowCheckedModeBanner: false,

      // ── Theme ────────────────────────────────────────────────────
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,

      // ── Router ───────────────────────────────────────────────────
      // GoRouter handles all route declarations (lib/core/routes/app_router.dart)
      // Each route uses a CustomTransitionPage (FadeTransition / SlideTransition)
      routerConfig: appRouter,

      // ── Scroll behavior ──────────────────────────────────────────
      // Allow mouse drag scrolling on desktop web
      scrollBehavior: const _WebScrollBehavior(),
    );
  }
}

/// Custom scroll behavior that enables pointer/mouse drag scrolling
/// on Flutter Web desktop targets (Chrome, Safari, etc.).
class _WebScrollBehavior extends MaterialScrollBehavior {
  const _WebScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        // PointerDeviceKind.trackpad — раскомментируй если Flutter >= 3.3
      };
}