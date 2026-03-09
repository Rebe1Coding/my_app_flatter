import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_card.dart';

class BlogSection extends StatelessWidget {
  const BlogSection({super.key});

  static const List<_BlogPost> _posts = [
    _BlogPost(
      category: 'Improvements',
      categoryColor: Color(0xFFE8F4FD),
      categoryTextColor: Color(0xFF1B6CA8),
      title: 'Automating Daily Tasks from Your Phone',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore aliqua. Est ut. Lorem ut sit. Ut de at.',
      date: 'April 24, 2023',
      imageColor: Color(0xFFDBEAF9),
      // TODO: Вставить превью (assets/images/blog_1.png)
      iconData: Icons.phone_android_outlined,
    ),
    _BlogPost(
      category: 'Tips & Tricks',
      categoryColor: Color(0xFFFFF3CD),
      categoryTextColor: Color(0xFFB07D00),
      title: 'Can You Automate Group Learning?',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore. Est de at.',
      date: 'April 24, 2023',
      imageColor: Color(0xFFFFF8E1),
      iconData: Icons.group_outlined,
    ),
    _BlogPost(
      category: 'News',
      categoryColor: Color(0xFFFFEEEE),
      categoryTextColor: Color(0xFFD64545),
      title: 'Our \$5,000,000 B Round Investors',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore. Tempor ut subfect. Dolor focus deleque ultra nisi.',
      date: 'April 24, 2023',
      imageColor: Color(0xFFFFF3E0),
      iconData: Icons.attach_money_rounded,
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
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Get smarter, with our blog.',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  _SeeAllButton(),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _posts.asMap().entries.map((e) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: e.key < 2 ? 24 : 0),
                      child: _BlogCard(post: e.value),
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

class _BlogPost {
  final String category;
  final Color categoryColor;
  final Color categoryTextColor;
  final String title;
  final String description;
  final String date;
  final Color imageColor;
  final IconData iconData;

  const _BlogPost({
    required this.category,
    required this.categoryColor,
    required this.categoryTextColor,
    required this.title,
    required this.description,
    required this.date,
    required this.imageColor,
    required this.iconData,
  });
}

class _BlogCard extends StatelessWidget {
  final _BlogPost post;
  const _BlogCard({required this.post});

  @override
  Widget build(BuildContext context) {
    return AnimatedHoverCard(
      backgroundColor: AppColors.white,
      borderRadius: 12,
      padding: EdgeInsets.zero,
      hoverElevation: 12,
      defaultElevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: post.imageColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Center(
              // TODO: Вставить изображение статьи (assets/images/blog_${post.title}.png)
              child: Icon(
                post.iconData,
                size: 48,
                color: post.categoryTextColor.withOpacity(0.6),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: post.categoryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    post.category,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: post.categoryTextColor,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  post.title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                        height: 1.3,
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  post.description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 13,
                        color: AppColors.textGray,
                        height: 1.6,
                      ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                Text(
                  post.date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SeeAllButton extends StatefulWidget {
  @override
  State<_SeeAllButton> createState() => _SeeAllButtonState();
}

class _SeeAllButtonState extends State<_SeeAllButton> {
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
          child: const Text('See All Posts'),
        ),
      ),
    );
  }
}
