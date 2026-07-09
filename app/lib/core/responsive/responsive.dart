import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 768;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 &&
      MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static int dashboardColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= 1700) return 4;
    if (width >= 1200) return 3;
    if (width >= 800) return 2;

    return 1;
  }

  static double pagePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width >= 1700) return 40;
    if (width >= 1200) return 30;
    if (width >= 800) return 20;

    return 15;
  }
}