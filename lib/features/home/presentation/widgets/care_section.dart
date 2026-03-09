import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class CareSection extends StatefulWidget {
  const CareSection({super.key});

  @override
  State<CareSection> createState() => _CareSectionState();
}

class _CareSectionState extends State<CareSection> {
  int _expandedIndex = 0;

  static const List<_FeatureItem> _items = [
    _FeatureItem(
      icon: Icons.wifi_tethering_rounded,
      title: 'Anti-loss technology',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    ),
    _FeatureItem(
      icon: Icons.swap_horiz_rounded,
      title: 'Exchange ready',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore.',
    ),
    _FeatureItem(
      icon: Icons.lock_outline_rounded,
      title: 'Fully encrypted',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore.',
    ),
    _FeatureItem(
      icon: Icons.tune_rounded,
      title: 'Plenty of options',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore.',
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
          color: AppColors.white,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 80,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Left content
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'We will take care of everything,\nso you can get back to relaxing.',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(height: 1.25),
                    ),
                    const SizedBox(height: 40),
                    ..._items.asMap().entries.map((e) {
                      return _ExpandableFeatureItem(
                        item: e.value,
                        isExpanded: _expandedIndex == e.key,
                        onTap: () {
                          setState(() {
                            _expandedIndex =
                                _expandedIndex == e.key ? -1 : e.key;
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(width: 80),
              // Right illustration
              Expanded(
                flex: 4,
                child: Container(
                  height: 380,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    // TODO: Вставить иллюстрацию (assets/images/care_illustration.png)
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(image: AssetImage('assets/images/care_illustration.png'), 
                        width: 500,
                        height: 400,
                        ),
                
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FeatureItem {
  final IconData icon;
  final String title;
  final String description;
  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _ExpandableFeatureItem extends StatelessWidget {
  final _FeatureItem item;
  final bool isExpanded;
  final VoidCallback onTap;

  const _ExpandableFeatureItem({
    required this.item,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isExpanded ? AppColors.primary : AppColors.border,
                    width: isExpanded ? 2 : 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isExpanded
                          ? AppColors.primary.withOpacity(0.1)
                          : AppColors.backgroundLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      // TODO: Вставить иконку (assets/icons/feature_${item.title.toLowerCase()}.png)
                      child: Icon(
                        item.icon,
                        size: 18,
                        color: isExpanded ? AppColors.primary : AppColors.textGray,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            isExpanded ? FontWeight.w600 : FontWeight.w500,
                        color: isExpanded
                            ? AppColors.textDark
                            : AppColors.textGray,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.textLight,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: isExpanded
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(64, 12, 16, 16),
                  child: Text(
                    item.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
