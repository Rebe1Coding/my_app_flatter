import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/nav_bar.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_card.dart';

class IntegrationsPage extends StatelessWidget {
  const IntegrationsPage({super.key});

  static const List<_Integration> _integrations = [
    _Integration(name: 'Slack', icon: Icons.chat_bubble_outline, color: Color(0xFFE8F5E9)),
    _Integration(name: 'Notion', icon: Icons.notes_outlined, color: Color(0xFFF5F5F5)),
    _Integration(name: 'GitHub', icon: Icons.code_outlined, color: Color(0xFFE8F4FD)),
    _Integration(name: 'Zapier', icon: Icons.bolt_outlined, color: Color(0xFFFFF3CD)),
    _Integration(name: 'Google Drive', icon: Icons.folder_outlined, color: Color(0xFFE8F5E9)),
    _Integration(name: 'Trello', icon: Icons.view_kanban_outlined, color: Color(0xFFE8F4FD)),
    _Integration(name: 'Asana', icon: Icons.task_alt_outlined, color: Color(0xFFFFEEEE)),
    _Integration(name: 'Jira', icon: Icons.bug_report_outlined, color: Color(0xFFE8F4FD)),
    _Integration(name: 'Salesforce', icon: Icons.cloud_outlined, color: Color(0xFFFFF3CD)),
  ];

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
            flexibleSpace: WhirlNavBar(currentRoute: AppRoutes.integrations),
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
                        'Integrations',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Connect Whirl with your favorite tools and automate across your entire stack.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 60),
                      Wrap(
                        spacing: 24,
                        runSpacing: 24,
                        children: _integrations
                            .map((i) => SizedBox(
                                  width: 200,
                                  child: _IntegrationCard(integration: i),
                                ))
                            .toList(),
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

class _Integration {
  final String name;
  final IconData icon;
  final Color color;
  const _Integration(
      {required this.name, required this.icon, required this.color});
}

class _IntegrationCard extends StatelessWidget {
  final _Integration integration;
  const _IntegrationCard({required this.integration});

  @override
  Widget build(BuildContext context) {
    return AnimatedHoverCard(
      backgroundColor: integration.color,
      borderRadius: 12,
      padding: const EdgeInsets.all(24),
      hoverElevation: 10,
      defaultElevation: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TODO: Вставить логотип интеграции (assets/icons/${integration.name.toLowerCase()}_logo.png)
          Icon(integration.icon, size: 32, color: AppColors.primary),
          const SizedBox(height: 12),
          Text(
            integration.name,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Connect and automate',
            style: TextStyle(fontSize: 12, color: AppColors.textGray),
          ),
        ],
      ),
    );
  }
}
