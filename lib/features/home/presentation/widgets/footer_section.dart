import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final horizontalPadding =
            maxWidth > 1200 ? (maxWidth - 1200) / 2 : 40.0;
        return Container(
          color: const Color(0xFFF9FAFB),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding, vertical: 60),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand column
                    SizedBox(
                      width: 220,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // TODO: Вставить логотип (assets/icons/logo.svg)
                          Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: const Icon(Icons.cyclone,
                                    color: Colors.white, size: 14),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Whirl',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Built rightNowIn Tech\nPowered by NowTech',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textLight,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 40),
                    // Info column
                    Expanded(
                      child: _FooterColumn(
                        title: 'Info',
                        links: ['Features', 'Pricing', 'Customers', 'Blog', 'Dispatch', 'Terms & Conditions', 'Privacy Policy'],
                      ),
                    ),
                    // Admin column
                    Expanded(
                      child: _FooterColumn(
                        title: 'Admin',
                        links: ['Log in', 'Sign up', 'Contact', 'Affiliates', 'API'],
                      ),
                    ),
                    // Newsletter column
                    SizedBox(
                      width: 260,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Newsletter',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Sign up for the latest\nnews, company insights,\nand Whirl updates.',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textGray,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _NewsletterInput(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.border),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding, vertical: 24),
                child: Row(
                  children: [
                    Text(
                      '© 2023 Whirl. All Rights Reserved. Realizations by EngineFire.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textLight,
                      ),
                    ),
                    const Spacer(),
                    // Social icons
                    // TODO: Вставить иконки соцсетей (assets/icons/twitter.svg, facebook.svg, instagram.svg)
                    _SocialIcon(icon: Icons.close, label: 'Twitter/X'),
                    const SizedBox(width: 12),
                    _SocialIcon(icon: Icons.facebook, label: 'Facebook'),
                    const SizedBox(width: 12),
                    _SocialIcon(icon: Icons.camera_alt_outlined, label: 'Instagram'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> links;

  const _FooterColumn({required this.title, required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map((link) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _FooterLink(text: link),
            )),
      ],
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String text;
  const _FooterLink({required this.text});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedDefaultTextStyle(
        duration: const Duration(milliseconds: 150),
        style: TextStyle(
          fontSize: 13,
          color: _hovered ? AppColors.primary : AppColors.textGray,
          fontWeight: _hovered ? FontWeight.w500 : FontWeight.w400,
        ),
        child: Text(widget.text),
      ),
    );
  }
}

class _NewsletterInput extends StatefulWidget {
  @override
  State<_NewsletterInput> createState() => _NewsletterInputState();
}

class _NewsletterInputState extends State<_NewsletterInput> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            style: const TextStyle(fontSize: 13),
            decoration: InputDecoration(
              hintText: 'Your email',
              hintStyle:
                  const TextStyle(color: AppColors.textLight, fontSize: 13),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.arrow_forward,
                color: Colors.white, size: 16),
          ),
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final String label;
  const _SocialIcon({required this.icon, required this.label});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Tooltip(
        message: widget.label,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: _hovered ? AppColors.primary : AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            widget.icon,
            size: 16,
            color: _hovered ? Colors.white : AppColors.textGray,
          ),
        ),
      ),
    );
  }
}
