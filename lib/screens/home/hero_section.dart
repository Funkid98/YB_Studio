import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utilities/responsive.dart';
import '../../widgets/animations/hero_3d_canvas.dart';
import '../../widgets/common/editorial_button.dart';

/// Full-bleed immersive 3D landing section with oversized typography
/// and smooth readability scrim over the WebGL studio environment.
class HeroSection extends StatefulWidget {
  final double scrollProgress;
  final VoidCallback onExploreWork;
  final VoidCallback onContact;

  const HeroSection({
    super.key,
    required this.scrollProgress,
    required this.onExploreWork,
    required this.onContact,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entry;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  double _pointerX = 0.0;
  double _pointerY = 0.0;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    )..forward();
    _fade = CurvedAnimation(parent: _entry, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entry, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _entry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = Responsive.isMobile(context);
    final padX = Responsive.horizontalPadding(context);
    final heroHeight = size.height.clamp(680.0, 1020.0);

    return MouseRegion(
      onHover: (event) {
        final nx = ((event.localPosition.dx / size.width) * 2 - 1).clamp(-1.0, 1.0);
        final ny = ((event.localPosition.dy / heroHeight) * 2 - 1).clamp(-1.0, 1.0);
        if ((nx - _pointerX).abs() > 0.008 || (ny - _pointerY).abs() > 0.008) {
          setState(() {
            _pointerX = nx;
            _pointerY = ny;
          });
        }
      },
      child: SizedBox(
        height: heroHeight,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Live Interactive 3D WebGL Environment
            Positioned.fill(
              child: Hero3DCanvas(
                scrollProgress: widget.scrollProgress,
                compact: isMobile,
                pointerX: _pointerX,
                pointerY: _pointerY,
              ),
            ),

            // 2. Editorial Gradient Scrim (protects headline legibility without dimming the 3D right side!)
            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.bg.withValues(alpha: isMobile ? 0.86 : 0.88),
                      AppColors.bg.withValues(alpha: isMobile ? 0.45 : 0.25),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.40, 0.72],
                  ),
                ),
              ),
            ),

          // Bottom fade to seamlessly blend into next section
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.bg.withValues(alpha: 0.45),
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.bg,
                  ],
                  stops: const [0.0, 0.2, 0.78, 1.0],
                ),
              ),
            ),
          ),

          // 3. Foreground Editorial Typography & CTA
          Padding(
            padding: EdgeInsets.only(
              left: padX,
              right: padX,
              top: isMobile ? 96 : 120,
              bottom: isMobile ? 36 : 48,
            ),
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),

                    // Owner & Profession eyebrow
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 28,
                          height: 1.5,
                          color: AppColors.accent,
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Text(
                            '${AppConstants.ownerName}  //  ${AppConstants.roleTitle}',
                            style: TextStyle(
                              fontFamily: AppTheme.monoFont,
                              fontSize: isMobile ? 10 : 12,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.2,
                              color: AppColors.accent,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Oversized Experimental Headline
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isMobile ? double.infinity : 760,
                      ),
                      child: Text(
                        AppConstants.heroHeadline,
                        style: TextStyle(
                          fontFamily: AppTheme.displayFont,
                          fontSize: Responsive.heroHeadlineSize(context),
                          fontWeight: FontWeight.w800,
                          letterSpacing: isMobile ? -1.8 : -3.2,
                          height: 0.9,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // Supporting micro-statement
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Text(
                        AppConstants.heroSubline,
                        style: TextStyle(
                          fontFamily: AppTheme.bodyFont,
                          fontSize: isMobile ? 14 : 16,
                          height: 1.6,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // Action Buttons
                    Wrap(
                      spacing: 16,
                      runSpacing: 14,
                      children: [
                        EditorialButton(
                          label: AppConstants.primaryCta,
                          icon: Icons.arrow_forward_sharp,
                          onPressed: widget.onExploreWork,
                        ),
                        EditorialButton(
                          label: "LET'S TALK",
                          primary: false,
                          onPressed: widget.onContact,
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Bottom Metadata Strip
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.south_east,
                              size: 14,
                              color: AppColors.accent,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isMobile
                                  ? 'SCROLL TO EXPLORE'
                                  : 'MOVE CURSOR TO INTERACT  •  SCROLL TO EXPLORE',
                              style: const TextStyle(
                                fontFamily: AppTheme.monoFont,
                                fontSize: 10,
                                letterSpacing: 1.8,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        if (!isMobile)
                          const Text(
                            'TUNISIA  //  AVAILABLE WORLDWIDE',
                            style: TextStyle(
                              fontFamily: AppTheme.monoFont,
                              fontSize: 10,
                              letterSpacing: 1.8,
                              color: AppColors.textMuted,
                            ),
                          ),
                      ],
                    ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
