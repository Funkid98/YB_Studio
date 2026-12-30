import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utilities/responsive.dart';
import '../../data/projects_data.dart';
import '../../models/project_model.dart';
import '../../widgets/common/before_after_slider.dart';
import '../../widgets/common/resolve_node_palette.dart';
import '../../widgets/common/section_header.dart';

/// Portfolio Showcase: Category filters (Commercials, Color Grading, Social Media,
/// Documentaries), editorial project grid, and interactive Color Grading Lab.
class WorkSection extends StatefulWidget {
  final ValueChanged<ProjectItem> onSelectProject;
  final GlobalKey colorLabKey;

  const WorkSection({
    super.key,
    required this.onSelectProject,
    required this.colorLabKey,
  });

  @override
  State<WorkSection> createState() => _WorkSectionState();
}

class _WorkSectionState extends State<WorkSection> {
  ProjectCategory? _selectedCategory; // null = ALL
  int _activeComparisonIndex = 0;
  ResolveGradeState _gradeState = ResolveGradeState.neutral;

  @override
  Widget build(BuildContext context) {
    final padX = Responsive.horizontalPadding(context);
    final padY = Responsive.sectionVerticalPadding(context);
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    final filtered = projectsByCategory(_selectedCategory);
    final comparisons = comparisonProjects;
    final activeComp = comparisons[_activeComparisonIndex % comparisons.length];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── SELECTED WORK GALLERY ──────────────────────────────────────────
        Padding(
          padding: EdgeInsets.symmetric(horizontal: padX, vertical: padY),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                index: '01',
                eyebrow: 'MEDIA POOL // SELECTED WORK',
                title: 'EDITS BUILT\nFOR IMPACT.',
                description:
                    'Commercial cuts, color grading transformations, vertical short-form edits, and documentary cuts — organized by craft.',
                trailing: Text(
                  '${filtered.length.toString().padLeft(2, '0')} / ${portfolioProjects.length.toString().padLeft(2, '0')} CLIPS',
                  style: const TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 11,
                    letterSpacing: 2.0,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Filter Bar
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _FilterChip(
                      label: 'ALL WORK',
                      count: portfolioProjects.length,
                      selected: _selectedCategory == null,
                      onTap: () => setState(() => _selectedCategory = null),
                    ),
                    const SizedBox(width: 10),
                    for (final cat in ProjectCategory.values) ...[
                      _FilterChip(
                        label: cat.label,
                        count: projectsByCategory(cat).length,
                        selected: _selectedCategory == cat,
                        onTap: () => setState(() => _selectedCategory = cat),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 44),

              // Responsive Editorial Project Grid
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                switchInCurve: Curves.easeOutCubic,
                child: LayoutBuilder(
                  key: ValueKey(_selectedCategory?.name ?? 'all'),
                  builder: (context, constraints) {
                    final cols = isMobile ? 1 : (isTablet ? 2 : 3);
                    const gap = 24.0;
                    final itemWidth =
                        (constraints.maxWidth - gap * (cols - 1)) / cols;

                    return Wrap(
                      spacing: gap,
                      runSpacing: 36,
                      children: [
                        for (final project in filtered)
                          SizedBox(
                            width: itemWidth,
                            child: _ProjectCard(
                              project: project,
                              onTap: () => widget.onSelectProject(project),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        // ── INTERACTIVE COLOR GRADING LAB (Before / After Slider) ──────────
        Container(
          key: widget.colorLabKey,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border.symmetric(
              horizontal: BorderSide(color: AppColors.border, width: 1),
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: padX, vertical: padY),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildColorLabText(comparisons, activeComp),
                    const SizedBox(height: 36),
                    _buildSliderFrame(activeComp),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 5,
                      child: _buildColorLabText(comparisons, activeComp),
                    ),
                    const SizedBox(width: 56),
                    Expanded(
                      flex: 4,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: _buildSliderFrame(activeComp),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildColorLabText(
      List<ProjectItem> comparisons, ProjectItem activeComp) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          index: '02',
          eyebrow: 'COLOR PAGE // NODE LAB',
          title: 'FROM RAW\nTO CINEMA.',
          description:
              'Drag the wipe handle across real footage to inspect how exposure recovery, contrast shaping, and split-toning define the final emotional mood.',
        ),
        const SizedBox(height: 28),

        // Signature DaVinci Resolve Lift / Gamma / Gain visual indicator
        const _ResolveColorWheelsRow(),
        const SizedBox(height: 18),

        // Interactive 4-node palette matching Youssef's real Resolve node tree!
        ResolveNodePalette(
          state: _gradeState,
          onChanged: (next) => setState(() => _gradeState = next),
        ),
        const SizedBox(height: 24),

        // Selector for comparison frames
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (int i = 0; i < comparisons.length; i++)
              GestureDetector(
                onTap: () => setState(() => _activeComparisonIndex = i),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: i == _activeComparisonIndex
                          ? AppColors.accent
                          : AppColors.bg,
                      border: Border.all(
                        color: i == _activeComparisonIndex
                            ? AppColors.accent
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      comparisons[i].title,
                      style: TextStyle(
                        fontFamily: AppTheme.monoFont,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                        color: i == _activeComparisonIndex
                            ? AppColors.bg
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildSliderFrame(ProjectItem activeComp) {
    return BeforeAfterSlider(
      key: ValueKey(activeComp.id),
      beforeAsset: activeComp.beforeImageAsset!,
      afterAsset: activeComp.afterImageAsset!,
      beforeLabel: activeComp.beforeLabel ?? 'RAW LOG',
      afterLabel: activeComp.afterLabel ?? 'GRADED LOOK',
      aspectRatio: activeComp.isPortrait ? 9 / 12 : 16 / 10,
      afterColorFilter: _gradeState.toColorFilter(),
    );
  }
}

class _FilterChip extends StatefulWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.selected;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          decoration: BoxDecoration(
            color: active
                ? AppColors.accent
                : (_hovered ? AppColors.surfaceElevated : AppColors.bg),
            border: Border.all(
              color: active
                  ? AppColors.accent
                  : (_hovered ? AppColors.textSecondary : AppColors.border),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.6,
                  color: active ? AppColors.bg : AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.count.toString().padLeft(2, '0'),
                style: TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 10,
                  color: active
                      ? AppColors.bg.withValues(alpha: 0.72)
                      : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final ProjectItem project;
  final VoidCallback onTap;

  const _ProjectCard({
    required this.project,
    required this.onTap,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visual Frame
            AspectRatio(
              aspectRatio: 4 / 3,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(
                    color: _hovered ? AppColors.accent : AppColors.border,
                    width: _hovered ? 1.5 : 1,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AnimatedScale(
                      duration: const Duration(milliseconds: 420),
                      curve: Curves.easeOutCubic,
                      scale: _hovered ? 1.06 : 1.0,
                      child: Image.asset(
                        p.thumbnailAsset,
                        fit: BoxFit.cover,
                        color: p.isPlaceholder
                            ? Colors.black.withValues(alpha: 0.58)
                            : (_hovered
                                ? Colors.black.withValues(alpha: 0.14)
                                : Colors.black.withValues(alpha: 0.25)),
                        colorBlendMode: BlendMode.darken,
                      ),
                    ),

                    // Top bar metadata
                    Positioned(
                      left: 14,
                      right: 14,
                      top: 14,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            color: AppColors.bg.withValues(alpha: 0.84),
                            child: Text(
                              '${p.indexCode} // ${p.duration}',
                              style: const TextStyle(
                                fontFamily: AppTheme.monoFont,
                                fontSize: 10,
                                letterSpacing: 1.4,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          if (p.isPlaceholder)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              color: AppColors.textPrimary.withValues(alpha: 0.9),
                              child: const Text(
                                'TEMPLATE SLOT',
                                style: TextStyle(
                                  fontFamily: AppTheme.monoFont,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.4,
                                  color: AppColors.bg,
                                ),
                              ),
                            )
                          else
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              color: AppColors.accent,
                              child: const Text(
                                'WATCH',
                                style: TextStyle(
                                  fontFamily: AppTheme.monoFont,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.4,
                                  color: AppColors.bg,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    // Center Play Glyph on hover
                    Center(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 220),
                        opacity: _hovered ? 1.0 : 0.0,
                        child: Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            border: Border.all(color: AppColors.bg, width: 1),
                          ),
                          child: const Icon(
                            Icons.play_arrow_sharp,
                            size: 28,
                            color: AppColors.bg,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Category & Format
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  p.category.label,
                  style: const TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.6,
                    color: AppColors.accent,
                  ),
                ),
                Text(
                  p.aspectRatioLabel,
                  style: const TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 10,
                    letterSpacing: 1.2,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Title + arrow
            Row(
              children: [
                Expanded(
                  child: Text(
                    p.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTheme.headingFont,
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.4,
                      color: _hovered ? AppColors.accent : AppColors.textPrimary,
                    ),
                  ),
                ),
                AnimatedSlide(
                  duration: const Duration(milliseconds: 180),
                  offset: _hovered ? const Offset(0.15, -0.15) : Offset.zero,
                  child: Icon(
                    Icons.north_east,
                    size: 18,
                    color: _hovered ? AppColors.accent : AppColors.textSecondary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),
            Text(
              p.subtitle,
              style: const TextStyle(
                fontFamily: AppTheme.bodyFont,
                fontSize: 13.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Minimal DaVinci Resolve inspired Lift / Gamma / Gain color wheels strip.
class _ResolveColorWheelsRow extends StatelessWidget {
  const _ResolveColorWheelsRow();

  @override
  Widget build(BuildContext context) {
    final wheels = [
      ('LIFT', const Offset(-0.22, 0.2), const Color(0xFF38BDF8)),
      ('GAMMA', const Offset(0.16, -0.1), const Color(0xFFF59E0B)),
      ('GAIN', const Offset(0.24, -0.18), AppColors.accent),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Wrap(
        spacing: 24,
        runSpacing: 14,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final w in wheels)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomPaint(
                  size: const Size(38, 38),
                  painter: _MiniColorWheelPainter(
                    dotOffset: w.$2,
                    tint: w.$3,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      w.$1,
                      style: const TextStyle(
                        fontFamily: AppTheme.monoFont,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.6,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'NODE 0${wheels.indexOf(w) + 1}',
                      style: const TextStyle(
                        fontFamily: AppTheme.monoFont,
                        fontSize: 9,
                        letterSpacing: 1.2,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _MiniColorWheelPainter extends CustomPainter {
  final Offset dotOffset;
  final Color tint;

  _MiniColorWheelPainter({required this.dotOffset, required this.tint});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 2;

    // Outer subtle ring (DaVinci panel style)
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.surfaceElevated
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = SweepGradient(
          colors: [
            const Color(0xFFFF4D42).withValues(alpha: 0.55),
            const Color(0xFFF59E0B).withValues(alpha: 0.45),
            const Color(0xFF10B981).withValues(alpha: 0.45),
            const Color(0xFF38BDF8).withValues(alpha: 0.55),
            const Color(0xFFA855F7).withValues(alpha: 0.45),
            const Color(0xFFFF4D42).withValues(alpha: 0.55),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    // Subtle crosshair
    final crossPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 0.8;
    canvas.drawLine(
      Offset(center.dx - radius + 5, center.dy),
      Offset(center.dx + radius - 5, center.dy),
      crossPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - radius + 5),
      Offset(center.dx, center.dy + radius - 5),
      crossPaint,
    );

    // Balance point dot
    final dot = center + Offset(dotOffset.dx * radius, dotOffset.dy * radius);
    canvas.drawCircle(dot, 3.2, Paint()..color = tint);
    canvas.drawCircle(
      dot,
      3.2,
      Paint()
        ..color = AppColors.textPrimary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );
  }

  @override
  bool shouldRepaint(_MiniColorWheelPainter oldDelegate) =>
      oldDelegate.dotOffset != dotOffset || oldDelegate.tint != tint;
}
