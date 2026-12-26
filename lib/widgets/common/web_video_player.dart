import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'web_video_player_stub.dart'
    if (dart.library.js_interop) 'web_video_player_web.dart';
import '../../core/theme/app_theme.dart';

/// Cross-platform HTML5 video player wrapper.
/// Uses a native `<video>` element on Flutter Web with full controls,
/// poster image, lazy metadata loading, and fullscreen support.
class PortfolioVideoPlayer extends StatelessWidget {
  final String videoUrl;
  final String posterAsset;
  final bool isPortrait;
  final bool isPlaceholder;
  final bool autoPlay;

  const PortfolioVideoPlayer({
    super.key,
    required this.videoUrl,
    required this.posterAsset,
    required this.isPortrait,
    this.isPlaceholder = false,
    this.autoPlay = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isPlaceholder || videoUrl.isEmpty || !kIsWeb) {
      return Container(
        color: AppColors.surface,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              posterAsset,
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.55),
              colorBlendMode: BlendMode.darken,
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.accent,
                          width: 1.2,
                        ),
                        color: AppColors.bg.withValues(alpha: 0.78),
                      ),
                      child: Icon(
                        isPlaceholder
                            ? Icons.video_file_outlined
                            : Icons.play_arrow_sharp,
                        color: AppColors.accent,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isPlaceholder
                          ? 'PLACEHOLDER SLOT — ADD VIDEO URL IN PROJECTS_DATA.DART'
                          : 'VIDEO PREVIEW READY ON WEB',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppTheme.monoFont,
                        fontSize: 11,
                        letterSpacing: 1.8,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    return buildWebVideoElement(
      videoUrl: videoUrl,
      posterAsset: posterAsset,
      autoPlay: autoPlay,
    );
  }
}
