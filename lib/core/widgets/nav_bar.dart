import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../routes/app_router.dart';

class WhirlNavBar extends StatefulWidget implements PreferredSizeWidget {
  final String currentRoute;

  const WhirlNavBar({super.key, required this.currentRoute});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  State<WhirlNavBar> createState() => _WhirlNavBarState();
}

class _WhirlNavBarState extends State<WhirlNavBar> {
  String? _hoveredItem;

  static const List<_NavItem> _navItems = [
    _NavItem(label: 'Features', route: AppRoutes.home),
    _NavItem(label: 'Pricing', route: AppRoutes.pricing),
    _NavItem(label: 'Integrations', route: AppRoutes.integrations),
    _NavItem(label: 'Learn', route: AppRoutes.learn),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          final horizontalPadding = maxWidth > 1200 ? (maxWidth - 1200) / 2 : 24.0;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Row(
              children: [
                // Logo
                // TODO: Вставить SVG логотип Whirl (assets/icons/logo.svg)
                _WhirlLogo(),
                const Spacer(),
                // Nav items
                Row(
                  children: _navItems.map((item) {
                    final isActive = widget.currentRoute == item.route ||
                        (item.route == AppRoutes.home &&
                            widget.currentRoute == '/');
                    return _NavLinkItem(
                      label: item.label,
                      route: item.route,
                      isActive: isActive,
                      isHovered: _hoveredItem == item.label,
                      onHoverChanged: (hovered) {
                        setState(() {
                          _hoveredItem = hovered ? item.label : null;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(width: 32),
                // Sign in button
                _SignInButton(),
                const SizedBox(width: 12),
                // Book a demo button
                _BookDemoButton(),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NavItem {
  final String label;
  final String route;
  const _NavItem({required this.label, required this.route});
}

class _WhirlLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // TODO: Вставить иконку логотипа (assets/icons/whirl_logo.png)
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Center(
            child: Icon(Icons.cyclone, color: Colors.white, size: 18),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Whirl',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class _NavLinkItem extends StatelessWidget {
  final String label;
  final String route;
  final bool isActive;
  final bool isHovered;
  final ValueChanged<bool> onHoverChanged;

  const _NavLinkItem({
    required this.label,
    required this.route,
    required this.isActive,
    required this.isHovered,
    required this.onHoverChanged,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => onHoverChanged(true),
      onExit: (_) => onHoverChanged(false),
      child: GestureDetector(
        onTap: () => context.go(route),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: isHovered
                ? AppColors.backgroundLight
                : Colors.transparent,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive
                      ? AppColors.primary
                      : (isHovered ? AppColors.textDark : AppColors.textGray),
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: isActive ? AppColors.primary : AppColors.textLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignInButton extends StatefulWidget {
  @override
  State<_SignInButton> createState() => _SignInButtonState();
}

class _SignInButtonState extends State<_SignInButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: _hovered ? AppColors.primary : AppColors.textGray,
          ),
          child: const Text('Sign in'),
        ),
      ),
    );
  }
}

class _BookDemoButton extends StatefulWidget {
  @override
  State<_BookDemoButton> createState() => _BookDemoButtonState();
}

class _BookDemoButtonState extends State<_BookDemoButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.primaryDark : AppColors.primary,
            borderRadius: BorderRadius.circular(6),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [],
          ),
          child: const Text(
            'Book a demo',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
