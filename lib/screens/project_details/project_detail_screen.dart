import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utilities/responsive.dart';
import '../../data/projects_data.dart';
import '../../models/project_model.dart';
import '../../widgets/common/before_after_slider.dart';
import '../../widgets/common/editorial_button.dart';
import '../../widgets/common/web_video_player.dart';

/// Dedicated project presentation page with large video player as centerpiece,
/// editing approach notes, tools used, optional before/after slider, and related cuts.
class ProjectDetailScreen extends StatelessWidget {
  final ProjectItem project;

  const ProjectDetailScreen({
    super.key,
    required this.project,
  });

  @override
  Widget build(BuildContext context) {
    final padX = Responsive.horizontalPadding(context);
    final isMobile = Responsive.isMobile(context);

    final related = portfolioProjects
        .where((p) => p.id != project.id)
        .toList()
      ..sort((a, b) {
        final aMatch = a.category == project.category ? 0 : 1;
        final bMatch = b.category == project.category ? 0 : 1;
        return aMatch.compareTo(bMatch);
      });
    final relatedSlice = related.take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          // Top Sticky Back Header
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.bg.withValues(alpha: 0.94),
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            toolbarHeight: 68,
            automaticallyImplyLeading: false,
            titleSpacing: padX,
            title: Row(
              children: [
                EditorialButton(
                  label: 'BACK TO WORK',
                  primary: false,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Spacer(),
                Text(
                  '${project.indexCode} // ${project.category.label}',
                  style: const TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 11,
                    letterSpacing: 2.0,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Divider(height: 1, color: AppColors.border),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: padX,
                vertical: isMobile ? 36 : 56,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Header
                  if (project.isPlaceholder)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      color: AppColors.textPrimary,
                      child: const Text(
                        'EDITABLE PLACEHOLDER SLOT — UPDATE IN LIB/DATA/PROJECTS_DATA.DART',
                        style: TextStyle(
                          fontFamily: AppTheme.monoFont,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: AppColors.bg,
                        ),
                      ),
                    ),
                  Text(
                    project.title,
                    style: TextStyle(
                      fontFamily: AppTheme.displayFont,
                      fontSize: Responsive.sectionTitleSize(context),
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.8,
                      height: 0.96,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    project.subtitle,
                    style: const TextStyle(
                      fontFamily: AppTheme.headingFont,
                      fontSize: 18,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 36),

                  // ── CENTERPIECE VIDEO PLAYER ──────────────────────────────
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: isMobile ? 520 : 640,
                          maxWidth: project.isPortrait ? 440 : 1280,
                        ),
                        child: AspectRatio(
                          aspectRatio: project.isPortrait ? 9 / 16 : 16 / 9,
                          child: PortfolioVideoPlayer(
                            videoUrl: project.videoUrl,
                            posterAsset: project.thumbnailAsset,
                            isPortrait: project.isPortrait,
                            isPlaceholder: project.isPlaceholder,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Metadata strip directly under player
                  Wrap(
                    spacing: 28,
                    runSpacing: 12,
                    children: [
                      _MetaItem(label: 'DURATION', value: project.duration),
                      _MetaItem(
                          label: 'FORMAT', value: project.aspectRatioLabel),
                      _MetaItem(
                          label: 'CATEGORY', value: project.category.label),
                      _MetaItem(
                          label: 'SOFTWARE',
                          value: project.softwareUsed.join(' / ')),
                    ],
                  ),

                  const SizedBox(height: 52),
                  const Divider(color: AppColors.border, height: 1),
                  const SizedBox(height: 48),

                  // ── DESCRIPTION & EDITING APPROACH ───────────────────────
                  isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDescriptionColumn(),
                            const SizedBox(height: 36),
                            _buildApproachColumn(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildDescriptionColumn()),
                            const SizedBox(width: 64),
                            Expanded(child: _buildApproachColumn()),
                          ],
                        ),

                  // Optional Before/After comparison if available
                  if (project.hasComparison) ...[
                    const SizedBox(height: 64),
                    const Divider(color: AppColors.border, height: 1),
                    const SizedBox(height: 48),
                    const Text(
                      'COLOR COMPARISON',
                      style: TextStyle(
                        fontFamily: AppTheme.monoFont,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2.2,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: BeforeAfterSlider(
                        beforeAsset: project.beforeImageAsset!,
                        afterAsset: project.afterImageAsset!,
                        beforeLabel: project.beforeLabel ?? 'BEFORE',
                        afterLabel: project.afterLabel ?? 'AFTER',
                      ),
                    ),
                  ],

                  // ── RELATED PROJECTS ─────────────────────────────────────
                  const SizedBox(height: 80),
                  const Divider(color: AppColors.border, height: 1),
                  const SizedBox(height: 48),
                  const Text(
                    'MORE PROJECTS',
                    style: TextStyle(
                      fontFamily: AppTheme.monoFont,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.2,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 28),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = isMobile ? 1 : 3;
                      const gap = 20.0;
                      final w =
                          (constraints.maxWidth - gap * (cols - 1)) / cols;
                      return Wrap(
                        spacing: gap,
                        runSpacing: 24,
                        children: [
                          for (final rel in relatedSlice)
                            SizedBox(
                              width: w,
                              child: _RelatedCard(
                                project: rel,
                                onTap: () {
                                  Navigator.of(context).pushReplacement(
                                    PageRouteBuilder(
                                      pageBuilder: (_, __, ___) =>
                                          ProjectDetailScreen(project: rel),
                                      transitionsBuilder:
                                          (_, anim, __, child) =>
                                              FadeTransition(
                                        opacity: anim,
                                        child: child,
                                      ),
                                      transitionDuration:
                                          const Duration(milliseconds: 300),
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'OVERVIEW',
          style: TextStyle(
            fontFamily: AppTheme.monoFont,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.0,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          project.description,
          style: const TextStyle(
            fontFamily: AppTheme.bodyFont,
            fontSize: 16,
            height: 1.7,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final tag in project.tags)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 10,
                    letterSpacing: 1.4,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildApproachColumn() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'EDITING APPROACH',
            style: TextStyle(
              fontFamily: AppTheme.monoFont,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 2.0,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            project.editingApproach,
            style: const TextStyle(
              fontFamily: AppTheme.bodyFont,
              fontSize: 15,
              height: 1.7,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final String label;
  final String value;

  const _MetaItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: AppTheme.monoFont,
            fontSize: 10,
            letterSpacing: 1.6,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontFamily: AppTheme.monoFont,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _RelatedCard extends StatefulWidget {
  final ProjectItem project;
  final VoidCallback onTap;

  const _RelatedCard({required this.project, required this.onTap});

  @override
  State<_RelatedCard> createState() => _RelatedCardState();
}

class _RelatedCardState extends State<_RelatedCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(
              color: _hovered ? AppColors.accent : AppColors.border,
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.asset(
                  p.thumbnailAsset,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.category.label,
                            style: const TextStyle(
                              fontFamily: AppTheme.monoFont,
                              fontSize: 9.5,
                              letterSpacing: 1.5,
                              color: AppColors.accent,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            p.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: AppTheme.headingFont,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.north_east,
                        size: 16, color: AppColors.accent),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
