import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua_leap/providers/theme_provider.dart';

import '../../../app/theme/theme.dart';

class WebHeader extends StatefulWidget {
  final VoidCallback? onScrollToFeatures;
  final VoidCallback? onScrollToVoice;
  final VoidCallback? onScrollToClassrooms;
  final VoidCallback? onScrollToLanguages;
  final VoidCallback? onScrollToAbout;
  final VoidCallback? onScrollToContact;
  final VoidCallback? onScrollToDownload;
  final VoidCallback? onLaunchWebApp;

  const WebHeader({
    super.key,
    this.onScrollToFeatures,
    this.onScrollToVoice,
    this.onScrollToClassrooms,
    this.onScrollToLanguages,
    this.onScrollToAbout,
    this.onScrollToContact,
    this.onScrollToDownload,
    this.onLaunchWebApp,
  });

  @override
  State<WebHeader> createState() => _WebHeaderState();
}

class _WebHeaderState extends State<WebHeader> {
  bool _isMobileMenuOpen = false;

  void _toggleTheme() {
    final current = themeNotifier.value;
    if (current == ThemeMode.dark) {
      themeNotifier.value = ThemeMode.light;
    } else {
      themeNotifier.value = ThemeMode.dark;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 1150;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: (isDark
                        ? const Color(0xFF0F172A).withValues(alpha: 0.8)
                        : Colors.white.withValues(alpha: 0.8)),
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  children: [
                    // Brand Logo
                    Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () {
                          // Scroll to top
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF6366F1).withValues(alpha: 0.35),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: SvgPicture.asset(
                              'assets/images/logo.svg',
                              height: 40,
                              colorFilter: const ColorFilter.mode(
                                  AppTheme.accentColor, BlendMode.srcIn),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFFA855F7), Color(0xFFEC4899)],
                            ).createShader(bounds),
                            child: const Text(
                              'LinguaLeap',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6366F1).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFF6366F1).withValues(alpha: 0.3),
                              ),
                            ),
                            child: const Text(
                              'AI',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6366F1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                    const Spacer(),

                    // Desktop Nav Items
                    if (!isMobile) ...[
                      _NavHoverButton(
                        label: 'Features',
                        onPressed: widget.onScrollToFeatures,
                      ),
                      const SizedBox(width: 4),
                      _NavHoverButton(
                        label: 'AI Voice',
                        onPressed: widget.onScrollToVoice,
                      ),
                      const SizedBox(width: 4),
                      _NavHoverButton(
                        label: 'Classrooms',
                        onPressed: widget.onScrollToClassrooms,
                      ),
                      const SizedBox(width: 4),
                      _NavHoverButton(
                        label: '29+ Languages',
                        onPressed: widget.onScrollToLanguages,
                      ),
                      const SizedBox(width: 4),
                      _NavHoverButton(
                        label: 'About',
                        onPressed: widget.onScrollToAbout,
                      ),
                      const SizedBox(width: 4),
                      _NavHoverButton(
                        label: 'Contact',
                        onPressed: widget.onScrollToContact,
                      ),
                      const SizedBox(width: 12),
                    ],

                    // Light / Dark Theme Switcher
                    IconButton(
                      tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                      onPressed: _toggleTheme,
                      icon: Icon(
                        isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                        color: isDark ? const Color(0xFFFACC15) : const Color(0xFF475569),
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Launch Web App Button
                    if (widget.onLaunchWebApp != null) ...[
                      ElevatedButton(
                        onPressed: widget.onLaunchWebApp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6366F1),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Web App',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.arrow_forward_rounded, size: 16),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],

                    // Download CTA header button
                    if (!isMobile)
                      OutlinedButton(
                        onPressed: widget.onScrollToDownload,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isDark ? Colors.white : const Color(0xFF1E293B),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          side: BorderSide(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.2)
                                : Colors.black.withValues(alpha: 0.15),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Get Mobile App',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),

                    // Mobile Menu Toggle Button
                    if (isMobile)
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _isMobileMenuOpen = !_isMobileMenuOpen;
                          });
                        },
                        icon: Icon(
                          _isMobileMenuOpen ? Icons.close_rounded : Icons.menu_rounded,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Mobile Animated Slide-Down Menu Drawer
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          height: (isMobile && _isMobileMenuOpen) ? 380 : 0,
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF0F172A).withValues(alpha: 0.95)
                    : Colors.white.withValues(alpha: 0.95),
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : Colors.black.withValues(alpha: 0.1),
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _MobileMenuItem(
                    icon: Icons.auto_awesome_rounded,
                    label: 'Features & AI Lessons',
                    onTap: () {
                      setState(() => _isMobileMenuOpen = false);
                      widget.onScrollToFeatures?.call();
                    },
                  ),
                  _MobileMenuItem(
                    icon: Icons.mic_rounded,
                    label: 'Real-Time Voice Validation',
                    onTap: () {
                      setState(() => _isMobileMenuOpen = false);
                      widget.onScrollToVoice?.call();
                    },
                  ),
                  _MobileMenuItem(
                    icon: Icons.groups_rounded,
                    label: 'Social Classrooms & Battles',
                    onTap: () {
                      setState(() => _isMobileMenuOpen = false);
                      widget.onScrollToClassrooms?.call();
                    },
                  ),
                  _MobileMenuItem(
                    icon: Icons.translate_rounded,
                    label: '29+ Supported Languages',
                    onTap: () {
                      setState(() => _isMobileMenuOpen = false);
                      widget.onScrollToLanguages?.call();
                    },
                  ),
                  _MobileMenuItem(
                    icon: Icons.info_outline_rounded,
                    label: 'About LinguaLeap',
                    onTap: () {
                      setState(() => _isMobileMenuOpen = false);
                      widget.onScrollToAbout?.call();
                    },
                  ),
                  _MobileMenuItem(
                    icon: Icons.mail_outline_rounded,
                    label: 'Contact Us',
                    onTap: () {
                      setState(() => _isMobileMenuOpen = false);
                      widget.onScrollToContact?.call();
                    },
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() => _isMobileMenuOpen = false);
                      widget.onScrollToDownload?.call();
                    },
                    icon: const Icon(Icons.download_rounded, size: 18),
                    label: const Text('Download App (iOS & Android)'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NavHoverButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;

  const _NavHoverButton({
    required this.label,
    this.onPressed,
  });

  @override
  State<_NavHoverButton> createState() => _NavHoverButtonState();
}

class _NavHoverButtonState extends State<_NavHoverButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: TextButton(
        onPressed: widget.onPressed,
        style: TextButton.styleFrom(
          foregroundColor: _isHovered
              ? const Color(0xFF6366F1)
              : (isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569)),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: TextStyle(
            fontSize: 14,
            fontWeight: _isHovered ? FontWeight.bold : FontWeight.w500,
            color: _isHovered
                ? const Color(0xFF6366F1)
                : (isDark ? Colors.grey[300] : const Color(0xFF334155)),
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

extension ColorExtension on Colors {
  static const Color slate300 = Color(0xFFCBD5E1);
}

class _MobileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MobileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon, color: const Color(0xFF6366F1), size: 20),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF1E293B),
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
