import '../core/constants/app_constants.dart';
import '../models/project_model.dart';

/// CENTRALIZED PORTFOLIO DATA
/// ---------------------------------------------------------------------------
/// All 9 entries below map to real videos from the `Projects/` folder,
/// transcoded for fast web streaming inside `web/assets/videos/`.
///
/// To add, edit, or remove a project, modify [portfolioProjects] below —
/// the gallery, category filters, and detail pages update automatically.
/// ---------------------------------------------------------------------------
const List<ProjectItem> portfolioProjects = [
  // ── 01: AlphaZ Apparel Showcase (Commercials) ─────────────────────────────
  ProjectItem(
    id: 'alphaz-apparel',
    indexCode: '01',
    title: 'ALPHAZ',
    subtitle: 'Apparel Product Edit',
    category: ProjectCategory.commercials,
    thumbnailAsset: 'assets/thumbnails/alphaz.jpg',
    videoUrl: 'assets/videos/alphaz.mp4',
    duration: '00:41',
    aspectRatioLabel: '9:16 VERTICAL',
    isPortrait: true,
    featured: true,
    description:
        'A clean promotional edit highlighting the AlphaZ graphic streetwear tee. Built around tight reveals, product focus, and deliberate pacing designed to keep attention on the garment from open to final frame.',
    editingApproach:
        'Structured the timeline around sharp visual hooks and rhythmic match-cuts leading into the back-print reveal. Balanced exposure and deepened blacks so the purple and white artwork pops cleanly against dark fabric.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['APPAREL EDIT', 'PRODUCT REVEAL', 'SOUND SYNC'],
  ),

  // ── 02: Color Grading Study (Color Grading) ───────────────────────────────
  ProjectItem(
    id: 'log-to-cinema-study',
    indexCode: '02',
    title: 'COLOR GRADING STUDY',
    subtitle: 'Log Footage Transformation',
    category: ProjectCategory.colorGrading,
    thumbnailAsset: 'assets/thumbnails/color_after.jpg',
    videoUrl: 'assets/videos/color_grading.mp4',
    duration: '00:17',
    aspectRatioLabel: '9:16 VERTICAL',
    isPortrait: true,
    featured: true,
    description:
        'An editorial look-development study built on raw flat-profile footage. Focused on recovering natural skin tones, shaping shadow depth, and balancing warm practical light against cooler ambient tones.',
    editingApproach:
        'Started with primary exposure normalization and contrast shaping, followed by subtle split-toning in the shadows and highlights to preserve a natural, cinematic feel without crushing detail.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['COLOR CORRECTION', 'SKIN TONES', 'LOOK DEV'],
    beforeImageAsset: 'assets/thumbnails/color_before.jpg',
    afterImageAsset: 'assets/thumbnails/color_after.jpg',
    beforeLabel: 'RAW LOG',
    afterLabel: 'GRADED LOOK',
  ),

  // ── 03: RAGE Gym Cut (Commercials / Insta Ad) ─────────────────────────────
  ProjectItem(
    id: 'rage-gym-cut',
    indexCode: '03',
    title: 'RAGE GYM EDIT',
    subtitle: 'Instagram Ad / Fitness Campaign',
    category: ProjectCategory.commercials,
    thumbnailAsset: 'assets/thumbnails/gym.jpg',
    videoUrl: 'assets/videos/gym.mp4',
    duration: '00:21',
    aspectRatioLabel: '9:16 VERTICAL',
    isPortrait: true,
    featured: true,
    description:
        'High-energy vertical Instagram ad crafted for fitness brand promotion. Opens with a quiet visual teaser before accelerating into kinetic training cuts driven by rhythm and sound accents.',
    editingApproach:
        'Used speed ramping, motion-aligned cuts, and tight audio hits to build momentum across every rep and movement transition. Graded with punchy contrast and restrained saturation for a gritty, cohesive look.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['INSTA AD', 'SPEED RAMP', 'SOUND DESIGN'],
  ),

  // ── 04: FastCut — Motion Trials (Social Media Content) ────────────────────
  ProjectItem(
    id: 'fastcut-motion-trials',
    indexCode: '04',
    title: 'FASTCUT — MOTION TRAILS',
    subtitle: 'Rhythm & Transition Study',
    category: ProjectCategory.socialMedia,
    thumbnailAsset: 'assets/thumbnails/fastcut.jpg',
    videoUrl: 'assets/videos/fastcut.mp4',
    duration: '00:11',
    aspectRatioLabel: '16:9 WIDESCREEN',
    isPortrait: false,
    featured: true,
    description:
        'A monochrome widescreen edit exploring speed, motion blur, and percussive pacing straight from the editing desk. Short, sharp, and built entirely around kinetic movement.',
    editingApproach:
        'Stripped away color to put total emphasis on timing, optical flow, and contrast. Layered overhead and close-up cuts on a tight beat grid so every transition flows seamlessly into the next frame.',
    softwareUsed: ['DaVinci Resolve'],
    tags: ['FAST CUT', 'MONOCHROME', 'TRANSITIONS'],
  ),

  // ── 05: AKATSUKI (Commercials / Insta Ad) ─────────────────────────────────
  ProjectItem(
    id: 'akatsuki-visual',
    indexCode: '05',
    title: 'AKATSUKI',
    subtitle: 'Instagram Ad / Streetwear Campaign',
    category: ProjectCategory.commercials,
    thumbnailAsset: 'assets/thumbnails/akatsuki.jpg',
    videoUrl: 'assets/videos/akatsuki.mp4',
    duration: '01:10',
    aspectRatioLabel: '9:16 VERTICAL',
    isPortrait: true,
    featured: true,
    description:
        'An extended vertical Instagram ad with a moody urban tone. Combines atmospheric pacing, deliberate framing, and deep desaturated color grading to sustain mood over a full minute-plus runtime.',
    editingApproach:
        'Let shots breathe longer than a typical rapid-fire reel while keeping visual continuity tight. Pulled highlights slightly cool and leaned into muted shadows for an editorial streetwear aesthetic.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['INSTA AD', 'URBAN MOOD', 'VERTICAL CUT'],
  ),

  // ── 06: Traveler Vlog — Documentary (Documentaries) ───────────────────────
  ProjectItem(
    id: 'traveler-vlog-doc',
    indexCode: '06',
    title: 'TRAVELER VLOG',
    subtitle: 'Long-Form Documentary Edit',
    category: ProjectCategory.documentaries,
    thumbnailAsset: 'assets/thumbnails/documentary_1.jpg',
    videoUrl: 'assets/videos/documentary_1.mp4',
    duration: '11:20',
    aspectRatioLabel: '16:9 WIDESCREEN',
    isPortrait: false,
    featured: true,
    description:
        'A full-length 11-minute traveler vlog documentary edited for narrative flow, pacing, and immersion. Shapes real travel moments into a cohesive story that stays engaging from the opening departure to the closing scene.',
    editingApproach:
        'Organized raw handheld footage into clear story beats, balancing candid dialogue with atmospheric b-roll sequences, natural ambient audio, and consistent color grading across shifting daylight and interior scenes.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['TRAVELER VLOG', 'LONG-FORM', 'NARRATIVE ARC'],
  ),

  // ── 07: Traveler Vlog Intro / Chapter 02 (Documentaries) ──────────────────
  ProjectItem(
    id: 'documentary-02',
    indexCode: '07',
    title: 'TRAVELER VLOG II',
    subtitle: 'Stylized Documentary Sequence',
    category: ProjectCategory.documentaries,
    thumbnailAsset: 'assets/thumbnails/documentary_2.jpg',
    videoUrl: 'assets/videos/documentary_2.mp4',
    duration: '01:50',
    aspectRatioLabel: '16:9 WIDESCREEN',
    isPortrait: false,
    featured: true,
    description:
        'An energetic documentary-style sequence blending editorial halftone title cards, character introductions, and punchy storytelling rhythm to establish tone and personality fast.',
    editingApproach:
        'Paired custom textured graphic freeze-frames with sharp timing, layered sound cues, and warm-to-dark transitions to keep the narrative playful and dynamic.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['MOTION GRAPHICS', 'STORYTELLING', 'DOCUMENTARY'],
  ),

  // ── 08: The Weaver (Commercials / Insta Ad) ───────────────────────────────
  ProjectItem(
    id: 'the-weaver',
    indexCode: '08',
    title: 'THE WEAVER',
    subtitle: 'Instagram Ad / Brand Film',
    category: ProjectCategory.commercials,
    thumbnailAsset: 'assets/thumbnails/the_weaver.jpg',
    videoUrl: 'assets/videos/the_weaver.mp4',
    duration: '02:02',
    aspectRatioLabel: '16:9 WIDESCREEN',
    isPortrait: false,
    featured: true,
    description:
        'A widescreen cinematic Instagram ad framed in anamorphic cinema bars with warm golden-hour tones and deliberate, atmospheric pacing.',
    editingApproach:
        'Built emotional weight through longer takes, restrained sound design, and earthy film-inspired color grading that matches natural outdoor light.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['INSTA AD', 'LETTERBOX', 'CINEMATIC GRADE'],
  ),

  // ── 09: Insta Reel (Social Media Content) ─────────────────────────────────
  ProjectItem(
    id: 'insta-reel',
    indexCode: '09',
    title: 'INSTA REEL',
    subtitle: 'Vertical Outdoor Edit',
    category: ProjectCategory.socialMedia,
    thumbnailAsset: 'assets/thumbnails/insta_reel.jpg',
    videoUrl: 'assets/videos/insta_reel.mp4',
    duration: '01:34',
    aspectRatioLabel: '9:16 VERTICAL',
    isPortrait: true,
    description:
        'A vertical outdoor social reel balancing crisp location framing, smooth transitions, and clean pacing built for mobile viewing.',
    editingApproach:
        'Combined wide establishing cuts with framed mid-shots and natural outdoor tones for visual consistency across the full 90-second runtime.',
    softwareUsed: ['DaVinci Resolve', 'Blackmagic Camera'],
    tags: ['INSTAGRAM REEL', 'OUTDOOR', 'VERTICAL CUT'],
  ),

  // ── 10: Mountain Color Correction (Color Grading) ─────────────────────────
  ProjectItem(
    id: 'mountain-color-correction',
    indexCode: '10',
    title: 'MOUNTAIN COLOR CORRECTION',
    subtitle: 'Raw Log to Alpine Cinema',
    category: ProjectCategory.colorGrading,
    thumbnailAsset: 'assets/thumbnails/mountain_after.jpg',
    videoUrl: 'assets/videos/mountain_grade.mp4',
    duration: '00:21',
    aspectRatioLabel: '16:9 WIDESCREEN',
    isPortrait: false,
    featured: true,
    description:
        'A landscape color correction and grading showcase transforming flat, desaturated mountain log footage into a rich alpine look with deep pine greens, crisp snow highlights, and a balanced teal sky.',
    editingApproach:
        'Normalized exposure and recovered sky/snow highlight roll-off first, then shaped contrast and introduced cool-teal depth in the skies while enriching natural greens and earthy foliage tones.',
    softwareUsed: ['DaVinci Resolve'],
    tags: ['COLOR CORRECTION', 'LANDSCAPE', 'LOG TO REC.709'],
    beforeImageAsset: 'assets/thumbnails/mountain_before.jpg',
    afterImageAsset: 'assets/thumbnails/mountain_after.jpg',
    beforeLabel: 'RAW LOG',
    afterLabel: 'GRADED LOOK',
  ),

  // ── 11: Wedding Sound Design (Sound Design) ───────────────────────────────
  ProjectItem(
    id: 'wedding-sound-design',
    indexCode: '11',
    title: 'WEDDING SOUND DESIGN',
    subtitle: 'Music & Audio Mix for Wedding Film',
    category: ProjectCategory.soundDesign,
    thumbnailAsset: 'assets/thumbnails/wedding_sound.jpg',
    videoUrl: 'assets/videos/wedding_sound.mp4',
    duration: '00:47',
    aspectRatioLabel: '16:9 WIDESCREEN',
    isPortrait: false,
    featured: true,
    description:
        'A custom sound design and music mix crafted specifically for a wedding video. Layered emotional musical pacing with subtle risers, tonal textures, and clean mastering to elevate the story.',
    editingApproach:
        'Focused on dynamic build-ups, warm frequency balance, and smooth transitions between emotional beats so the audio supports cinematic wedding visuals without overpowering dialogue.',
    softwareUsed: ['DaVinci Resolve', 'Adobe Premiere Pro'],
    tags: ['SOUND DESIGN', 'WEDDING MUSIC', 'AUDIO MIX'],
  ),
];

List<ProjectItem> projectsByCategory(ProjectCategory? category) {
  if (category == null) return portfolioProjects;
  return portfolioProjects.where((p) => p.category == category).toList();
}

List<ProjectItem> get comparisonProjects =>
    portfolioProjects.where((p) => p.hasComparison).toList();
