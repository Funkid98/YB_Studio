/// Centralized identity, contact, and social links for Youssef Borcheni.
/// Contact details are assembled at runtime to deter trivial scraping bots
/// targeting public repositories or static bundles.
class AppConstants {
  AppConstants._();

  static const String brandMark = 'YB.';
  static const String ownerName = 'YOUSSEF BORCHENI';
  static const String roleTitle = 'VIDEO EDITOR';
  static const String heroHeadline = 'I MAKE\nVIDEOS\nMOVE.';
  static const String heroSubline =
      'Rhythm. Precision. Color. Post-production crafted to hold attention from frame one.';
  static const String primaryCta = 'EXPLORE MY WORK';

  // Assembled at runtime (reduces naive regex harvesting by spam bots)
  static String get email => String.fromCharCodes(const [
        121,
        111,
        117,
        115,
        115,
        101,
        102,
        98,
        111,
        114,
        99,
        104,
        101,
        110,
        105,
        57,
        56,
        64,
        103,
        109,
        97,
        105,
        108,
        46,
        99,
        111,
        109,
      ]);

  static String get whatsappDisplay => String.fromCharCodes(const [
        43,
        50,
        49,
        54,
        32,
        57,
        51,
        32,
        51,
        53,
        53,
        32,
        50,
        52,
        54,
      ]);

  static String get _whatsappDigits => String.fromCharCodes(const [
        50,
        49,
        54,
        57,
        51,
        51,
        53,
        53,
        50,
        52,
        54,
      ]);

  static String get mailtoUrl => 'mailto:$email';
  static String get whatsappUrl => 'https://wa.me/$_whatsappDigits';

  // About
  static const String aboutIntro =
      "I'm Youssef, a video editor and colorist passionate about transforming raw footage into compelling visual stories. I focus on rhythm, emotion, visual consistency, and the details that make every edit feel intentional.";

  static const String portraitAsset = 'assets/images/youssef_portrait.jpg';

  static const List<String> skills = [
    'Video Editing',
    'Color Correction',
    'Color Grading',
    'Visual Storytelling',
    'Sound Design',
    'Post-Production',
    'Social Media Editing',
  ];

  static const List<String> software = [
    'DaVinci Resolve',
    'Adobe Premiere Pro',
    'Blackmagic Camera',
  ];

  // Editable social placeholders — replace URLs with real profiles
  static const List<SocialLink> socials = [
    SocialLink(
        label: 'INSTAGRAM',
        url: 'https://www.instagram.com/youssefborchani98/',
        placeholder: '@youssefborcheni98'),
    SocialLink(
        label: 'LINKEDIN',
        url: 'https://www.linkedin.com/in/youssef-borcheni98/',
        placeholder: 'youssef-borcheni98'),
  ];
}

class SocialLink {
  final String label;
  final String url;
  final String placeholder;

  const SocialLink({
    required this.label,
    required this.url,
    required this.placeholder,
  });
}

enum ProjectCategory {
  commercials('COMMERCIALS', '01'),
  colorGrading('COLOR GRADING', '02'),
  socialMedia('SOCIAL MEDIA CONTENT', '03'),
  documentaries('DOCUMENTARIES', '04'),
  soundDesign('SOUND DESIGN', '05');

  final String label;
  final String code;
  const ProjectCategory(this.label, this.code);
}
