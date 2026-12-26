import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utilities/responsive.dart';
import '../../widgets/common/editorial_button.dart';

/// Bold closing contact section with working Email & WhatsApp actions
/// plus editable social placeholders and minimal studio footer.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }

  @override
  Widget build(BuildContext context) {
    final padX = Responsive.horizontalPadding(context);
    final padY = Responsive.sectionVerticalPadding(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      padding: EdgeInsets.only(
        left: padX,
        right: padX,
        top: padY,
        bottom: 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 24, height: 1.5, color: AppColors.accent),
              const SizedBox(width: 12),
              const Text(
                '04 // CONTACT',
                style: TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.2,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          Text(
            'HAVE A PROJECT\nIN MIND?',
            style: TextStyle(
              fontFamily: AppTheme.displayFont,
              fontSize:
                  isMobile ? 40 : Responsive.sectionTitleSize(context) + 12,
              fontWeight: FontWeight.w800,
              letterSpacing: -2.0,
              height: 0.94,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            "LET'S MAKE IT MOVE.",
            style: TextStyle(
              fontFamily: AppTheme.displayFont,
              fontSize: isMobile ? 28 : 42,
              fontWeight: FontWeight.w700,
              letterSpacing: -1.0,
              color: AppColors.accent,
            ),
          ),

          const SizedBox(height: 40),

          // Primary Contact Actions
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              EditorialButton(
                label: "LET'S TALK",
                icon: Icons.mail_outline,
                onPressed: () => _openUrl(AppConstants.mailtoUrl),
              ),
              EditorialButton(
                label: 'CHAT ON WHATSAPP',
                primary: false,
                icon: Icons.north_east,
                onPressed: () => _openUrl(AppConstants.whatsappUrl),
              ),
            ],
          ),

          const SizedBox(height: 48),

          // Direct Contact Details Row
          Wrap(
            spacing: 56,
            runSpacing: 24,
            children: [
              _ContactInfoTile(
                label: 'EMAIL',
                value: AppConstants.email,
                onTap: () => _openUrl(AppConstants.mailtoUrl),
              ),
              _ContactInfoTile(
                label: 'WHATSAPP',
                value: AppConstants.whatsappDisplay,
                onTap: () => _openUrl(AppConstants.whatsappUrl),
              ),
            ],
          ),

          const SizedBox(height: 52),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 28),

          // Editable Social Links (placeholders)
          Wrap(
            spacing: 28,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'SOCIALS',
                style: TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 10,
                  letterSpacing: 2.0,
                  color: AppColors.textMuted,
                ),
              ),
              for (final s in AppConstants.socials)
                _SocialTextLink(
                  label: s.label,
                  onTap: () => _openUrl(s.url),
                ),
            ],
          ),

          const SizedBox(height: 36),

          // Minimal Footer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '© 2026 YOUSSEF BORCHENI',
                style: TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 10,
                  letterSpacing: 1.6,
                  color: AppColors.textMuted,
                ),
              ),
              if (!isMobile)
                const Text(
                  'VIDEO EDITOR | FILMMAKER',
                  style: TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 10,
                    letterSpacing: 1.6,
                    color: AppColors.textMuted,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactInfoTile extends StatefulWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const _ContactInfoTile({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  State<_ContactInfoTile> createState() => _ContactInfoTileState();
}

class _ContactInfoTileState extends State<_ContactInfoTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.label,
              style: const TextStyle(
                fontFamily: AppTheme.monoFont,
                fontSize: 10,
                letterSpacing: 2.0,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.value,
              style: TextStyle(
                fontFamily: AppTheme.headingFont,
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: _hovered ? AppColors.accent : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialTextLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _SocialTextLink({required this.label, required this.onTap});

  @override
  State<_SocialTextLink> createState() => _SocialTextLinkState();
}

class _SocialTextLinkState extends State<_SocialTextLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: TextStyle(
            fontFamily: AppTheme.monoFont,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.8,
            color: _hovered ? AppColors.accent : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
