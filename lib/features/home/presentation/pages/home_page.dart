import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/nav_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/trusted_section.dart';
import '../widgets/features_section.dart';
import '../widgets/care_section.dart';
import '../widgets/about_section.dart';
import '../widgets/cta_section.dart';
import '../widgets/tasks_section.dart';
import '../widgets/blog_section.dart';
import '../widgets/get_started_section.dart';
import '../widgets/footer_section.dart';

/// HomePage assembles all landing page sections in a scrollable layout.
/// Uses a CustomScrollView with SliverAppBar for the sticky navigation.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Sticky navigation bar
          SliverAppBar(
            pinned: true,
            floating: true,
            snap: false,
            elevation: 0,
            toolbarHeight: 64,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            shadowColor: Colors.black12,
            forceElevated: true,
            automaticallyImplyLeading: false,
            flexibleSpace: WhirlNavBar(currentRoute: AppRoutes.home),
          ),
          // All page sections
          SliverToBoxAdapter(
            child: Column(
              children: const [
                HeroSection(),
                TrustedSection(),
                FeaturesSection(),
                CareSection(),
                AboutSection(),
                CtaSection(),
                TasksSection(),
                BlogSection(),
                GetStartedSection(),
                FooterSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
