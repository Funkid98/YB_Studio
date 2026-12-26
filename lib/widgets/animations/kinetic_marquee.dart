import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Infinite editorial kinetic ticker band echoing a film reel / studio strip.
class KineticMarquee extends StatefulWidget {
  final List<String> items;
  final double height;
  final bool accentBackground;

  const KineticMarquee({
    super.key,
    required this.items,
    this.height = 46,
    this.accentBackground = false,
  });

  @override
  State<KineticMarquee> createState() => _KineticMarqueeState();
}

class _KineticMarqueeState extends State<KineticMarquee>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 26),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = widget.accentBackground ? AppColors.accent : AppColors.surface;
    final fg = widget.accentBackground ? AppColors.bg : AppColors.textPrimary;
    final dot = widget.accentBackground ? AppColors.bg : AppColors.accent;

    final phrase = widget.items.join('   •   ');

    return Container(
      height: widget.height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: bg,
        border: Border.symmetric(
          horizontal: BorderSide(
            color: widget.accentBackground ? AppColors.accent : AppColors.border,
            width: 1,
          ),
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return LayoutBuilder(
            builder: (context, constraints) {
              return FractionalTranslation(
                translation: Offset(-_controller.value * 0.5, 0),
                child: OverflowBox(
                  alignment: Alignment.centerLeft,
                  maxWidth: double.infinity,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(4, (idx) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 40),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              phrase,
                              style: TextStyle(
                                fontFamily: AppTheme.monoFont,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 2.2,
                                color: fg,
                              ),
                            ),
                            const SizedBox(width: 40),
                            Container(
                              width: 6,
                              height: 6,
                              color: dot,
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
