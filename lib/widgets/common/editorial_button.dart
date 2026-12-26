import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Sharp, architectural editorial CTA button matching the studio identity.
class EditorialButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool primary;
  final IconData? icon;
  final EdgeInsetsGeometry? padding;

  const EditorialButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.primary = true,
    this.icon,
    this.padding,
  });

  @override
  State<EditorialButton> createState() => _EditorialButtonState();
}

class _EditorialButtonState extends State<EditorialButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isPrimary = widget.primary;
    final bgColor = isPrimary
        ? (_hovered ? AppColors.textPrimary : AppColors.accent)
        : (_hovered ? AppColors.accent : Colors.transparent);
    final fgColor = isPrimary
        ? AppColors.bg
        : (_hovered ? AppColors.bg : AppColors.textPrimary);
    final borderColor = isPrimary
        ? (_hovered ? AppColors.textPrimary : AppColors.accent)
        : (_hovered ? AppColors.accent : AppColors.textPrimary.withValues(alpha: 0.35));

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: widget.padding ??
              const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            color: bgColor,
            border: Border.all(color: borderColor, width: 1.2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: AppTheme.monoFont,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.8,
                  color: fgColor,
                ),
              ),
              if (widget.icon != null) ...[
                const SizedBox(width: 10),
                AnimatedSlide(
                  duration: const Duration(milliseconds: 200),
                  offset: _hovered ? const Offset(0.18, 0) : Offset.zero,
                  child: Icon(widget.icon, size: 16, color: fgColor),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
