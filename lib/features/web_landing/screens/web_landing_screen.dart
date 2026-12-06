import 'package:flutter/material.dart';
import 'package:lingua_leap/features/web_landing/widgets/animated_background.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_header.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_hero.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_action_points.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_stats_section.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_about_section.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_contact_section.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_footer.dart';

class WebLandingScreen extends StatefulWidget {
  final VoidCallback? onLaunchWebApp;

  const WebLandingScreen({super.key, this.onLaunchWebApp});

  @override
  State<WebLandingScreen> createState() => _WebLandingScreenState();
}

class _WebLandingScreenState extends State<WebLandingScreen> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _actionPointsKey = GlobalKey();
  final GlobalKey _statsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  final GlobalKey _downloadKey = GlobalKey();

  void _scrollToKey(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: Stack(
          children: [
            // Scrollable Content
            Positioned.fill(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    const SizedBox(height: 80), // Space for sticky header

                    // Hero Section
                    KeyedSubtree(
                      key: _heroKey,
                      child: WebHero(
                        onExploreFeatures: () => _scrollToKey(_actionPointsKey),
                        onLaunchWebApp: widget.onLaunchWebApp,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Stats Highlights Section
                    KeyedSubtree(
                      key: _statsKey,
                      child: const WebStatsSection(),
                    ),

                    const SizedBox(height: 40),

                    // Body Action Points Section
                    KeyedSubtree(
                      key: _actionPointsKey,
                      child: const WebActionPointsSection(),
                    ),

                    const SizedBox(height: 40),

                    // About Section
                    KeyedSubtree(
                      key: _aboutKey,
                      child: const WebAboutSection(),
                    ),

                    const SizedBox(height: 40),

                    // Contact Section
                    KeyedSubtree(
                      key: _contactKey,
                      child: const WebContactSection(),
                    ),

                    const SizedBox(height: 60),

                    // Footer Section
                    KeyedSubtree(
                      key: _downloadKey,
                      child: WebFooter(
                        onScrollToTop: _scrollToTop,
                        onScrollToFeatures: () => _scrollToKey(_actionPointsKey),
                        onScrollToVoice: () => _scrollToKey(_actionPointsKey),
                        onScrollToClassrooms: () => _scrollToKey(_actionPointsKey),
                        onScrollToLanguages: () => _scrollToKey(_actionPointsKey),
                        onScrollToAbout: () => _scrollToKey(_aboutKey),
                        onScrollToContact: () => _scrollToKey(_contactKey),
                        onLaunchWebApp: widget.onLaunchWebApp,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Fixed Sticky Header Bar at the top
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: WebHeader(
                onScrollToFeatures: () => _scrollToKey(_actionPointsKey),
                onScrollToVoice: () => _scrollToKey(_actionPointsKey),
                onScrollToClassrooms: () => _scrollToKey(_actionPointsKey),
                onScrollToLanguages: () => _scrollToKey(_actionPointsKey),
                onScrollToAbout: () => _scrollToKey(_aboutKey),
                onScrollToContact: () => _scrollToKey(_contactKey),
                onScrollToDownload: () => _scrollToKey(_downloadKey),
                onLaunchWebApp: widget.onLaunchWebApp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
