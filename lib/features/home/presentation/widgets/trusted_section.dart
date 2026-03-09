import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class TrustedSection extends StatelessWidget {
  const TrustedSection({super.key});

  static const List<String> _companies = [
    'Focusfox',
    'NowInTech',
    'Optimer',
    'Carded',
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
            vertical: 32,
          ),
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
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _companies.map((company) => _CompanyLogo(name: company)).toList(),
              ),
              const SizedBox(height: 10),
              const Divider(color: AppColors.border),
            ],
          ),
        );
      },
    );
  }
}

class _CompanyLogo extends StatefulWidget {
  final String name;
  const _CompanyLogo({required this.name});

  @override
  State<_CompanyLogo> createState() => _CompanyLogoState();
}

class _CompanyLogoState extends State<_CompanyLogo> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: _hovered ? 1.0 : 0.5,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image(
              image: AssetImage('assets/icons/${widget.name.toLowerCase()}_logo.png'),
              width: 40,
              height: 40,
            ),
            const SizedBox(width: 8),
            Text(
              widget.name,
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
