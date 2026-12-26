import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utilities/responsive.dart';

/// Oversized editorial section heading with monospaced index marker.
class SectionHeader extends StatelessWidget {
  final String index;
  final String eyebrow;
  final String title;
  final String? description;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.index,
    required this.eyebrow,
    required this.title,
    this.description,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 1.5,
              color: AppColors.accent,
            ),
            const SizedBox(width: 12),
            Text(
              '$index // $eyebrow',
              style: const TextStyle(
                fontFamily: AppTheme.monoFont,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.2,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          title,
          style: TextStyle(
            fontFamily: AppTheme.displayFont,
            fontSize: Responsive.sectionTitleSize(context),
            fontWeight: FontWeight.w800,
            letterSpacing: -1.6,
            height: 0.96,
            color: AppColors.textPrimary,
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              description!,
              style: const TextStyle(
                fontFamily: AppTheme.bodyFont,
                fontSize: 15,
                height: 1.65,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ],
    );

    if (trailing == null) return titleBlock;

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleBlock,
          const SizedBox(height: 24),
          trailing!,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: titleBlock),
        const SizedBox(width: 32),
        trailing!,
      ],
    );
  }
}
