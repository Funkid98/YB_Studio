import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utilities/responsive.dart';
import '../../widgets/common/section_header.dart';

/// Artistic About section featuring Youssef's real portrait, statement,
/// skills list, and post-production toolset.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final padX = Responsive.horizontalPadding(context);
    final padY = Responsive.sectionVerticalPadding(context);
    final isMobile = Responsive.isMobile(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padX, vertical: padY),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPortrait(),
                const SizedBox(height: 40),
                _buildContent(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: _buildPortrait(),
                  ),
                ),
                const SizedBox(width: 64),
                Expanded(
                  flex: 6,
                  child: _buildContent(),
                ),
              ],
            ),
    );
  }

  Widget _buildPortrait() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            // Offset architectural lime frame behind portrait
            Positioned(
              left: 12,
              top: 12,
              right: -12,
              bottom: -12,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.accent.withValues(alpha: 0.45),
                    width: 1,
                  ),
                ),
              ),
            ),
            AspectRatio(
              aspectRatio: 4 / 4.6,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  AppConstants.portraitAsset,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 26),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              AppConstants.ownerName,
              style: TextStyle(
                fontFamily: AppTheme.monoFont,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.0,
                color: AppColors.textPrimary,
              ),
            ),
            const Text(
              'EDITOR / COLORIST',
              style: TextStyle(
                fontFamily: AppTheme.monoFont,
                fontSize: 10,
                letterSpacing: 1.8,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          index: '03',
          eyebrow: 'ABOUT',
          title: 'EVERY CUT\nIS INTENTIONAL.',
        ),
        const SizedBox(height: 30),

        // Exact user-provided bio
        const Text(
          AppConstants.aboutIntro,
          style: TextStyle(
            fontFamily: AppTheme.headingFont,
            fontSize: 20,
            fontWeight: FontWeight.w400,
            height: 1.55,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 44),
        const Divider(color: AppColors.border, height: 1),
        const SizedBox(height: 32),

        // Skills
        const Text(
          'DISCIPLINES / SKILLS',
          style: TextStyle(
            fontFamily: AppTheme.monoFont,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.0,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final skill in AppConstants.skills)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: Text(
                  skill.toUpperCase(),
                  style: const TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 11,
                    letterSpacing: 1.4,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 36),

        // Software Stack
        const Text(
          'SOFTWARE & TOOLS',
          style: TextStyle(
            fontFamily: AppTheme.monoFont,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.0,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final sw in AppConstants.software)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.bg,
                  border: Border.all(color: AppColors.accent, width: 1.2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      color: AppColors.accent,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      sw.toUpperCase(),
                      style: const TextStyle(
                        fontFamily: AppTheme.headingFont,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
