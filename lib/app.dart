import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'models/project_model.dart';
import 'screens/about/about_section.dart';
import 'screens/contact/contact_section.dart';
import 'screens/home/hero_section.dart';
import 'screens/project_details/project_detail_screen.dart';
import 'screens/work/work_section.dart';
import 'widgets/animations/kinetic_marquee.dart';
import 'widgets/navigation/studio_nav_bar.dart';

class YoussefPortfolioApp extends StatelessWidget {
  const YoussefPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YOUSSEF BORCHENI — Video Editor & Colorist',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const PortfolioHomeShell(),
    );
  }
}

class PortfolioHomeShell extends StatefulWidget {
  const PortfolioHomeShell({super.key});

  @override
  State<PortfolioHomeShell> createState() => _PortfolioHomeShellState();
}

class _PortfolioHomeShellState extends State<PortfolioHomeShell> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _workKey = GlobalKey();
  final GlobalKey _colorLabKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  bool _navScrolled = false;
  double _heroScrollProgress = 0.0;
  bool _mobileMenuOpen = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final offset = _scrollController.offset;
    final nextScrolled = offset > 40;
    final nextProgress = (offset / 900.0).clamp(0.0, 1.0);
    if (nextScrolled != _navScrolled ||
        (nextProgress - _heroScrollProgress).abs() > 0.01) {
      setState(() {
        _navScrolled = nextScrolled;
        _heroScrollProgress = nextProgress;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(String id) {
    final targetKey = switch (id) {
      'hero' => _heroKey,
      'work' => _workKey,
      'color-lab' => _colorLabKey,
      'about' => _aboutKey,
      'contact' => _contactKey,
      _ => _heroKey,
    };
    final ctx = targetKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 680),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _openProject(ProjectItem project) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => ProjectDetailScreen(project: project),
        transitionsBuilder: (_, animation, __, child) {
          final fade = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          final slide = Tween<Offset>(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(fade);
          return FadeTransition(
            opacity: fade,
            child: SlideTransition(position: slide, child: child),
          );
        },
        transitionDuration: const Duration(milliseconds: 340),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 00. 3D IMMERSIVE HERO
                Container(
                  key: _heroKey,
                  child: HeroSection(
                    scrollProgress: _heroScrollProgress,
                    onExploreWork: () => _scrollToSection('work'),
                    onContact: () => _scrollToSection('contact'),
                  ),
                ),

                // Kinetic Studio Reel Divider
                const KineticMarquee(
                  accentBackground: true,
                  items: [
                    'VIDEO EDITING',
                    'COLOR GRADING',
                    'COMMERCIALS',
                    'SOCIAL MEDIA EDITS',
                    'DOCUMENTARIES',
                    'SOUND DESIGN',
                  ],
                ),

                // 01 & 02. PORTFOLIO GALLERY + INTERACTIVE COLOR LAB
                Container(
                  key: _workKey,
                  child: WorkSection(
                    onSelectProject: _openProject,
                    colorLabKey: _colorLabKey,
                  ),
                ),

                // 03. ABOUT
                Container(
                  key: _aboutKey,
                  child: const AboutSection(),
                ),

                // Subtle dark marquee above contact
                const KineticMarquee(
                  accentBackground: false,
                  items: [
                    'DAVINCI RESOLVE',
                    'ADOBE PREMIERE PRO',
                    'BLACKMAGIC CAMERA',
                    'RHYTHM',
                    'EMOTION',
                    'VISUAL CONSISTENCY',
                  ],
                ),

                // 04. CONTACT & FOOTER
                Container(
                  key: _contactKey,
                  child: const ContactSection(),
                ),
              ],
            ),
          ),

          // Sticky Top Navigation Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: StudioNavBar(
              scrolled: _navScrolled,
              onNavigate: _scrollToSection,
              onOpenMenu: () => setState(() => _mobileMenuOpen = true),
            ),
          ),

          // Mobile Navigation Overlay
          if (_mobileMenuOpen)
            Positioned.fill(
              child: MobileNavOverlay(
                onNavigate: _scrollToSection,
                onClose: () => setState(() => _mobileMenuOpen = false),
              ),
            ),
        ],
      ),
    );
  }
}
