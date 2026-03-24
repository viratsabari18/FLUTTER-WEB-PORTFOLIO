import 'package:flutter/material.dart';
import '../widgets/home/hero_section.dart';
import '../widgets/about/about_section.dart';
import '../widgets/experience/experience_section.dart';
import '../widgets/projects/projects_section.dart';
import '../widgets/skills/skills_section.dart';
import '../widgets/contact/contact_section.dart';
import '../widgets/navigation/navbar.dart';
import '../data/portfolio_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final _portfolioData = PortfolioDataProvider.getPortfolioData();
  String _activeSection = 'home';

  final Map<String, GlobalKey> _sectionKeys = {
    'home': GlobalKey(),
    'about': GlobalKey(),
    'projects': GlobalKey(),
    'skills': GlobalKey(),
    'experience': GlobalKey(),
    'contact': GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    double position = _scrollController.position.pixels;
    String? active;

    _sectionKeys.forEach((key, value) {
      final RenderBox? box = value.currentContext?.findRenderObject() as RenderBox?;
      if (box != null) {
        final offset = box.localToGlobal(Offset.zero).dy;
        if (offset <= 150 && offset >= -50) {
          active = key;
        }
      }
    });

    if (active != null && active != _activeSection) {
      setState(() {
        _activeSection = active!;
      });
    }
  }

  void scrollToSection(String sectionId) {
    final key = _sectionKeys[sectionId];
    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      setState(() {
        _activeSection = sectionId;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F1729), Color(0xFF1E293B), Color(0xFF0F1729)],
          ),
        ),
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverToBoxAdapter(
              child: Navbar(
                activeSection: _activeSection,
                onNavTap: scrollToSection,
                portfolioData: _portfolioData,
              ),
            ),
            SliverToBoxAdapter(
              child: HeroSection(
                data: _portfolioData,
                onViewProjects: () => scrollToSection('projects'),
                onContact: () => scrollToSection('contact'),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                key: _sectionKeys['about'],
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: AboutSection(data: _portfolioData),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                key: _sectionKeys['projects'],
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: ProjectsSection(projects: _portfolioData.projects),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                key: _sectionKeys['skills'],
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: SkillsSection(
                  skills: _portfolioData.skills,
                  tools: _portfolioData.tools,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                key: _sectionKeys['experience'],
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: ExperienceSection(experiences: _portfolioData.experience),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                key: _sectionKeys['contact'],
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: ContactSection(personalInfo: _portfolioData.personalInfo),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 40),
            ),
          ],
        ),
      ),
    );
  }
}
