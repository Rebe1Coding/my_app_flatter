import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Добавьте эту зависимость в pubspec.yaml
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/animated_card.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  static const List<_FeatureCardData> _features = [
    _FeatureCardData(
      title: 'Fast. Really fast.',
      description:
          'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliqua ex ea commodo consequat.',
      color: Color(0xFFFAEA73),
      iconPath: 'assets/icons/feature_fast.png', // Путь к PNG иконке
    ),
    _FeatureCardData(
      title: 'More bang for buck.', 
      description:
          'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliqua ex ea commodo consequat.',
      color: Color(0xffcceff6),
      iconPath: 'assets/icons/feature_camera.png', // Путь к PNG иконке
    ),
    _FeatureCardData(
      title: 'Safe and secure.',
      description:
          'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliqua ex ea commodo consequat.',
      color: Color(0xfff7cedc),
      iconPath: 'assets/icons/feature_secure.png', // Путь к PNG иконке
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
            vertical: 64,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _features.asMap().entries.map((e) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: e.key == 0 ? 0 : 16,
                    right: e.key == 2 ? 0 : 16,
                  ),
                  child: _FeatureCard(data: e.value),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

class _FeatureCardData {
  final String title;
  final String description;
  final Color color;
  final String iconPath; // Изменено с iconData на iconPath

  const _FeatureCardData({
    required this.title,
    required this.description,
    required this.color,
    required this.iconPath,
  });
}

class _FeatureCard extends StatelessWidget {
  final _FeatureCardData data;
  const _FeatureCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return AnimatedHoverCard(
      backgroundColor: data.color,
      borderRadius: 16,
      padding: const EdgeInsets.all(28),
      hoverElevation: 12,
      defaultElevation: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: _buildIcon(data.iconPath),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            data.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            data.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(String iconPath) {
    // Определяем тип иконки по расширению файла
    if (iconPath.endsWith('.svg')) {
      // Для SVG иконок используем SvgPicture.asset
      return SvgPicture.asset(
        iconPath,
        width: 26,
        height: 26,
      );
    } else {
      // Для PNG и других растровых изображений используем Image.asset
      return Image.asset(
        iconPath,
        width: 50,
        height: 50,
      );
    }
  }
}