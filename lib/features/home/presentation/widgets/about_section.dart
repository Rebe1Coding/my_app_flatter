import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const List<_AboutItem> _items = [
    _AboutItem(
      icon: Icons.dashboard_outlined,
      title: 'All on one place.',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, quis nostrud exercitation ullamco ex ea commodo consequat.',
    ),
    _AboutItem(
      icon: Icons.notifications_none_rounded,
      title: 'Get daily alerts.',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, quis nostrud exercitation incididunt ut labore.',
    ),
    _AboutItem(
      icon: Icons.verified_user_outlined,
      title: 'Safe and secure.',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, quis nostrud exercitation ullamco ex ea commodo consequat.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final horizontalPadding =
            maxWidth > 1200 ? (maxWidth - 1200) / 2 : 40.0;
        return Container(
          color: AppColors.backgroundLight,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 80,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section title
              Expanded(
                flex: 3,
                child: Text(
                  "What's Whirl\nall about?",
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              const SizedBox(width: 40),
              // Three items
              Expanded(
                flex: 7,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _items.asMap().entries.map((e) {
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: e.key == 0 ? 0 : 20,
                        ),
                        child: _AboutItemWidget(item: e.value),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AboutItem {
  final IconData icon;
  final String title;
  final String description;
  const _AboutItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _AboutItemWidget extends StatefulWidget {
  final _AboutItem item;
  const _AboutItemWidget({required this.item});

  @override
  State<_AboutItemWidget> createState() => _AboutItemWidgetState();
}

class _AboutItemWidgetState extends State<_AboutItemWidget> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primary
                  : AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              // TODO: Вставить иконку (assets/icons/about_${widget.item.title}.png)
              child: Icon(
                widget.item.icon,
                size: 22,
                color: _hovered ? AppColors.white : AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            widget.item.title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.item.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
