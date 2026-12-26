import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utilities/responsive.dart';
import '../animations/live_timecode.dart';

/// Fixed architectural top navigation bar with smooth scroll-to-section links.
class StudioNavBar extends StatelessWidget {
  final bool scrolled;
  final void Function(String sectionId) onNavigate;
  final VoidCallback onOpenMenu;

  const StudioNavBar({
    super.key,
    required this.scrolled,
    required this.onNavigate,
    required this.onOpenMenu,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final padX = Responsive.horizontalPadding(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      height: isMobile ? 64 : 74,
      padding: EdgeInsets.symmetric(horizontal: padX),
      decoration: BoxDecoration(
        color: scrolled
            ? AppColors.bg.withValues(alpha: 0.92)
            : AppColors.bg.withValues(alpha: 0.35),
        border: Border(
          bottom: BorderSide(
            color: scrolled ? AppColors.border : Colors.transparent,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Brand mark
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => onNavigate('hero'),
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontFamily: AppTheme.displayFont,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    color: AppColors.textPrimary,
                  ),
                  children: [
                    TextSpan(text: 'YB'),
                    TextSpan(
                      text: '.',
                      style: TextStyle(color: AppColors.accent),
                    ),
                    TextSpan(
                      text: 'STUDIO',
                      style: TextStyle(
                        fontFamily: AppTheme.monoFont,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 2.2,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const Spacer(),

          if (!isMobile) ...[
            const LiveTimecode(),
            const SizedBox(width: 36),
            _NavLink(label: 'WORK', onTap: () => onNavigate('work')),
            const SizedBox(width: 24),
            _NavLink(label: 'COLOR LAB', onTap: () => onNavigate('color-lab')),
            const SizedBox(width: 24),
            _NavLink(label: 'ABOUT', onTap: () => onNavigate('about')),
            const SizedBox(width: 24),
            _NavLink(
              label: 'CONTACT',
              accent: true,
              onTap: () => onNavigate('contact'),
            ),
          ] else
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: onOpenMenu,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border, width: 1),
                    color: AppColors.surface,
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'MENU',
                        style: TextStyle(
                          fontFamily: AppTheme.monoFont,
                          fontSize: 11,
                          letterSpacing: 1.8,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.menu, size: 16, color: AppColors.accent),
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

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool accent;

  const _NavLink({
    required this.label,
    required this.onTap,
    this.accent = false,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.accent ? AppColors.accent : AppColors.textPrimary;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.label,
              style: TextStyle(
                fontFamily: AppTheme.monoFont,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.0,
                color: _hovered ? AppColors.accent : baseColor,
              ),
            ),
            const SizedBox(height: 3),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 1.5,
              width: _hovered ? 24 : 0,
              color: AppColors.accent,
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-screen mobile navigation overlay.
class MobileNavOverlay extends StatelessWidget {
  final void Function(String sectionId) onNavigate;
  final VoidCallback onClose;

  const MobileNavOverlay({
    super.key,
    required this.onNavigate,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      ('00', 'HOME', 'hero'),
      ('01', 'SELECTED WORK', 'work'),
      ('02', 'COLOR LAB', 'color-lab'),
      ('03', 'ABOUT', 'about'),
      ('04', 'CONTACT', 'contact'),
    ];

    return Material(
      color: AppColors.bg.withValues(alpha: 0.98),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    AppConstants.ownerName,
                    style: TextStyle(
                      fontFamily: AppTheme.monoFont,
                      fontSize: 11,
                      letterSpacing: 2.0,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  IconButton(
                    onPressed: onClose,
                    icon: const Icon(Icons.close, color: AppColors.accent),
                  ),
                ],
              ),
              const Spacer(),
              for (final item in items) ...[
                GestureDetector(
                  onTap: () {
                    onClose();
                    onNavigate(item.$3);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          item.$1,
                          style: const TextStyle(
                            fontFamily: AppTheme.monoFont,
                            fontSize: 12,
                            color: AppColors.accent,
                          ),
                        ),
                        const SizedBox(width: 18),
                        Text(
                          item.$2,
                          style: const TextStyle(
                            fontFamily: AppTheme.displayFont,
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(color: AppColors.border, height: 1),
              ],
              const Spacer(),
              Text(
                AppConstants.email,
                style: const TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                AppConstants.whatsappDisplay,
                style: const TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 12,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
