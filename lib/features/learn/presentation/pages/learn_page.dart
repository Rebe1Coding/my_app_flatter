import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/nav_bar.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_card.dart';

class LearnPage extends StatelessWidget {
  const LearnPage({super.key});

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
            flexibleSpace: WhirlNavBar(currentRoute: AppRoutes.learn),
          ),
          SliverToBoxAdapter(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxWidth = constraints.maxWidth;
                final horizontalPadding =
                    maxWidth > 1200 ? (maxWidth - 1200) / 2 : 40.0;
                return Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding, vertical: 80),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Learn',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Resources, guides, and tutorials to help you get the most out of Whirl.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 60),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _LearnCard(
                              icon: Icons.menu_book_outlined,
                              title: 'Documentation',
                              description:
                                  'Complete reference for all Whirl features, APIs, and configuration.',
                              color: AppColors.cardBlue,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: _LearnCard(
                              icon: Icons.play_circle_outline,
                              title: 'Video Tutorials',
                              description:
                                  'Step-by-step video guides for common use cases and workflows.',
                              color: AppColors.cardYellow,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: _LearnCard(
                              icon: Icons.forum_outlined,
                              title: 'Community',
                              description:
                                  'Join our community to ask questions and share your automations.',
                              color: AppColors.cardPink,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LearnCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _LearnCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedHoverCard(
      backgroundColor: color,
      borderRadius: 16,
      padding: const EdgeInsets.all(32),
      hoverElevation: 12,
      defaultElevation: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TODO: Вставить иконку раздела (assets/icons/learn_icon.png)
          Icon(icon, size: 40, color: AppColors.primary),
          const SizedBox(height: 20),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
