import 'package:flutter/material.dart';
import 'package:portfolio/data/portfolio_data.dart';
import 'package:portfolio/widgets/contact_section.dart';
import 'package:portfolio/widgets/content_sections.dart';
import 'package:portfolio/widgets/hero_section.dart';
import 'package:portfolio/widgets/nav_bar.dart';

class Portfolio extends StatefulWidget {
  const Portfolio({super.key});

  @override
  State<Portfolio> createState() => _PortfolioState();
}

class _PortfolioState extends State<Portfolio> {
  final _scrollController = ScrollController();
  final _aboutKey = GlobalKey();
  final _stackKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _contactKey = GlobalKey();

  static const _scrollDuration = Duration(milliseconds: 600);
  static const _scrollCurve = Curves.easeInOutCubic;

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: _scrollDuration,
      curve: _scrollCurve,
    );
  }

  void _scrollToTop() => _scrollController.animateTo(
    0,
    duration: _scrollDuration,
    curve: _scrollCurve,
  );

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavBar(
            onLogoTap: _scrollToTop,
            items: [
              const NavItem.link('./sinum', PortfolioData.sinumDriveUrl),
              NavItem('./about', () => _scrollTo(_aboutKey)),
              NavItem('./stack', () => _scrollTo(_stackKey)),
              NavItem('./projects', () => _scrollTo(_projectsKey)),
              NavItem('./contact', () => _scrollTo(_contactKey)),
            ],
          ),
          Expanded(
            child: SelectionArea(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    HeroSection(
                      onProjectsPressed: () => _scrollTo(_projectsKey),
                      onContactPressed: () => _scrollTo(_contactKey),
                    ),
                    AboutSection(key: _aboutKey),
                    StackSection(key: _stackKey),
                    ProjectsSection(key: _projectsKey),
                    ContactSection(key: _contactKey),
                    const PageFooter(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
