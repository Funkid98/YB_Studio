import 'package:flutter/widgets.dart';

/// Responsive breakpoints tailored for desktop studio, laptop, tablet, and mobile.
class Responsive {
  Responsive._();

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 680;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= 680 && w < 1080;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 1080;

  static double horizontalPadding(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 680) return 20;
    if (w < 1080) return 36;
    if (w < 1440) return 56;
    return 80;
  }

  static double sectionVerticalPadding(BuildContext context) {
    if (isMobile(context)) return 72;
    if (isTablet(context)) return 96;
    return 128;
  }

  static double heroHeadlineSize(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 460) return 46;
    if (w < 680) return 60;
    if (w < 1080) return 82;
    if (w < 1380) return 104;
    return 128;
  }

  static double sectionTitleSize(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 680) return 34;
    if (w < 1080) return 48;
    return 64;
  }
}
