import 'package:flutter/material.dart';
import 'dart:async';
import '../../core/theme/app_theme.dart';

/// Subtle post-production SMPTE timecode ticker (24 fps style).
class LiveTimecode extends StatefulWidget {
  const LiveTimecode({super.key});

  @override
  State<LiveTimecode> createState() => _LiveTimecodeState();
}

class _LiveTimecodeState extends State<LiveTimecode> {
  Timer? _timer;
  int _frames = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 125), (_) {
      if (!mounted) return;
      setState(() => _frames = (_frames + 3) % (24 * 60 * 60));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ff = (_frames % 24).toString().padLeft(2, '0');
    final ss = ((_frames ~/ 24) % 60).toString().padLeft(2, '0');
    final mm = ((_frames ~/ (24 * 60)) % 60).toString().padLeft(2, '0');
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'TC 01:$mm:$ss:$ff',
          style: const TextStyle(
            fontFamily: AppTheme.monoFont,
            fontSize: 11,
            letterSpacing: 1.8,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
