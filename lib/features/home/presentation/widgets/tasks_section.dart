import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class TasksSection extends StatelessWidget {
  const TasksSection({super.key});

  static const List<_TaskItem> _items = [
    _TaskItem(
      icon: Icons.school_outlined,
      title: 'Learn your options.',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.',
    ),
    _TaskItem(
      icon: Icons.campaign_outlined,
      title: 'Stay informed.',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore at dolorem.',
    ),
    _TaskItem(
      icon: Icons.auto_awesome_outlined,
      title: 'Automate it all.',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore tempor ipsum.',
    ),
    _TaskItem(
      icon: Icons.trending_up_rounded,
      title: 'Stay informed.',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et consectetur.',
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your tasks, automated.',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 12),
              Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod\ntempor incididunt ut labore et dolore magna aliqua.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 52),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _items.asMap().entries.map((e) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: e.key < 3 ? 32 : 0),
                      child: _TaskItemWidget(item: e.value),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TaskItem {
  final IconData icon;
  final String title;
  final String description;
  const _TaskItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _TaskItemWidget extends StatefulWidget {
  final _TaskItem item;
  const _TaskItemWidget({required this.item});

  @override
  State<_TaskItemWidget> createState() => _TaskItemWidgetState();
}

class _TaskItemWidgetState extends State<_TaskItemWidget> {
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
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primary
                  : AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              // TODO: Вставить иконку задачи (assets/icons/task_${widget.item.title}.png)
              child: Icon(
                widget.item.icon,
                size: 24,
                color: _hovered ? Colors.white : AppColors.primary,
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
