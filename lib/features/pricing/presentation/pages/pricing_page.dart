import 'package:flutter/material.dart';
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
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxWidth = constraints.maxWidth;
                final horizontalPadding =
                    maxWidth > 1200 ? (maxWidth - 1200) / 2 : 40.0;
                return Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding, vertical: 80),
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
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Expanded(child: _PricingCard(
                            title: 'Starter',
                            price: '\$9',
                            period: '/month',
                            description: 'Perfect for individuals and small teams getting started.',
                            features: ['Up to 5 automations', '100 tasks/month', 'Basic analytics', 'Email support'],
                            isHighlighted: false,
                          )),
                          SizedBox(width: 24),
                          Expanded(child: _PricingCard(
                            title: 'Pro',
                            price: '\$29',
                            period: '/month',
                            description: 'For growing teams that need more power and flexibility.',
                            features: ['Unlimited automations', '10,000 tasks/month', 'Advanced analytics', 'Priority support', 'API access'],
                            isHighlighted: true,
                          )),
                          SizedBox(width: 24),
                          Expanded(child: _PricingCard(
                            title: 'Enterprise',
                            price: 'Custom',
                            period: '',
                            description: 'For large organizations with custom requirements.',
                            features: ['Everything in Pro', 'Custom integrations', 'Dedicated support', 'SLA guarantee', 'SSO / SAML'],
                            isHighlighted: false,
                          )),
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
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: isHighlighted ? Colors.white : AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: price,
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w800,
                    color: isHighlighted ? Colors.white : AppColors.textDark,
                  ),
                ),
                TextSpan(
                  text: period,
                  style: TextStyle(
                    fontSize: 16,
                    color: isHighlighted
                        ? Colors.white70
                        : AppColors.textGray,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: isHighlighted ? Colors.white70 : AppColors.textGray,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 28),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 18,
                      color: isHighlighted
                          ? Colors.white70
                          : AppColors.primary,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      f,
                      style: TextStyle(
                        fontSize: 14,
                        color: isHighlighted ? Colors.white : AppColors.textGray,
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: isHighlighted ? Colors.white : AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Get Started',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: isHighlighted ? AppColors.primary : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
