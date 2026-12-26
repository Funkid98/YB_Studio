import '../core/constants/app_constants.dart';

/// Represents a single portfolio project.
/// All projects are configured in `lib/data/projects_data.dart`.
class ProjectItem {
  final String id;
  final String indexCode;
  final String title;
  final String subtitle;
  final ProjectCategory category;
  final String thumbnailAsset;
  final String videoUrl; // Relative web path (assets/videos/...) or external URL
  final String duration;
  final String aspectRatioLabel; // e.g. '9:16 VERTICAL' or '16:9 WIDESCREEN'
  final bool isPortrait;
  final String description;
  final String editingApproach;
  final List<String> softwareUsed;
  final List<String> tags;
  final bool isPlaceholder;
  final bool featured;

  // Optional before/after frames for Color Grading comparisons
  final String? beforeImageAsset;
  final String? afterImageAsset;
  final String? beforeLabel;
  final String? afterLabel;

  const ProjectItem({
    required this.id,
    required this.indexCode,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.thumbnailAsset,
    required this.videoUrl,
    required this.duration,
    required this.aspectRatioLabel,
    required this.isPortrait,
    required this.description,
    required this.editingApproach,
    required this.softwareUsed,
    required this.tags,
    this.isPlaceholder = false,
    this.featured = false,
    this.beforeImageAsset,
    this.afterImageAsset,
    this.beforeLabel,
    this.afterLabel,
  });

  bool get hasComparison =>
      beforeImageAsset != null && afterImageAsset != null;
}
