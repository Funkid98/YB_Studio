import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Interactive Before / After comparison slider for Color Grading showcases.
/// Supports smooth pointer drag and touch gestures.
class BeforeAfterSlider extends StatefulWidget {
  final String beforeAsset;
  final String afterAsset;
  final String beforeLabel;
  final String afterLabel;
  final double aspectRatio;
  final ColorFilter? afterColorFilter;

  const BeforeAfterSlider({
    super.key,
    required this.beforeAsset,
    required this.afterAsset,
    this.beforeLabel = 'RAW LOG',
    this.afterLabel = 'GRADED LOOK',
    this.aspectRatio = 9 / 12,
    this.afterColorFilter,
  });

  @override
  State<BeforeAfterSlider> createState() => _BeforeAfterSliderState();
}

class _BeforeAfterSliderState extends State<BeforeAfterSlider> {
  double _split = 0.5;
  bool _dragging = false;

  void _updateSplit(Offset localPos, double width) {
    if (width <= 0) return;
    setState(() {
      _split = (localPos.dx / width).clamp(0.04, 0.96);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: widget.aspectRatio,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final handleX = w * _split;

          return MouseRegion(
            cursor: SystemMouseCursors.resizeLeftRight,
            child: GestureDetector(
              onHorizontalDragStart: (d) {
                setState(() => _dragging = true);
                _updateSplit(d.localPosition, w);
              },
              onHorizontalDragUpdate: (d) => _updateSplit(d.localPosition, w),
              onHorizontalDragEnd: (_) => setState(() => _dragging = false),
              onTapDown: (d) => _updateSplit(d.localPosition, w),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border, width: 1),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // AFTER (Graded) — full base layer (supports live Resolve Node ColorFilter!)
                    widget.afterColorFilter != null
                        ? ColorFiltered(
                            colorFilter: widget.afterColorFilter!,
                            child: Image.asset(
                              widget.afterAsset,
                              fit: BoxFit.cover,
                              filterQuality: FilterQuality.medium,
                            ),
                          )
                        : Image.asset(
                            widget.afterAsset,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.medium,
                          ),

                    // BEFORE (Raw Log) — clipped left portion
                    ClipRect(
                      clipper: _LeftClipper(_split),
                      child: Image.asset(
                        widget.beforeAsset,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),

                    // Corner labels
                    Positioned(
                      left: 14,
                      top: 14,
                      child: _TagBadge(
                        label: widget.beforeLabel,
                        isAccent: false,
                      ),
                    ),
                    Positioned(
                      right: 14,
                      top: 14,
                      child: _TagBadge(
                        label: widget.afterLabel,
                        isAccent: true,
                      ),
                    ),

                    // Bottom percentage readout
                    Positioned(
                      left: 14,
                      bottom: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        color: AppColors.bg.withValues(alpha: 0.72),
                        child: Text(
                          'WIPE ${(_split * 100).round()}% // DRAG TO COMPARE',
                          style: const TextStyle(
                            fontFamily: AppTheme.monoFont,
                            fontSize: 10,
                            letterSpacing: 1.4,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),

                    // Divider line + handle
                    Positioned(
                      left: handleX - 1,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 2,
                        color: AppColors.accent,
                      ),
                    ),
                    Positioned(
                      left: handleX - 20,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 140),
                          scale: _dragging ? 1.12 : 1.0,
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.bg,
                              border: Border.all(
                                color: AppColors.accent,
                                width: 1.5,
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.chevron_left,
                                    size: 16, color: AppColors.accent),
                                Icon(Icons.chevron_right,
                                    size: 16, color: AppColors.accent),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LeftClipper extends CustomClipper<Rect> {
  final double fraction;
  _LeftClipper(this.fraction);

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width * fraction, size.height);

  @override
  bool shouldReclip(_LeftClipper oldClipper) => oldClipper.fraction != fraction;
}

class _TagBadge extends StatelessWidget {
  final String label;
  final bool isAccent;

  const _TagBadge({required this.label, required this.isAccent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      color: isAccent ? AppColors.accent : AppColors.bg.withValues(alpha: 0.85),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: AppTheme.monoFont,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
          color: isAccent ? AppColors.bg : AppColors.textPrimary,
        ),
      ),
    );
  }
}
