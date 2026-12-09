import 'package:flutter/material.dart';

/// Scoped layout, animation, and styling constants for the Projects section.
class ProjectSectionConstants {
  static const int initialVisibleCount = 6;
  static const int maxTagsShown = 4;

  static const double desktopBreakpoint = 1024.0;
  static const double tabletBreakpoint = 640.0;
  static const double maxSectionWidth = 1200.0;

  static const double gridSpacing = 24.0;
  static const double thumbnailAspectRatio = 16 / 10;
  static const double cardBorderRadius = 16.0;
  static const double cardPadding = 20.0;
  static const double cardHoverLiftY = -2.0;
  static const double imageHoverScale = 1.02;

  static const Duration mountRevealDuration = Duration(milliseconds: 340);
  static const Duration mountStaggerStep = Duration(milliseconds: 65);
  static const Duration filterSwitchDuration = Duration(milliseconds: 240);
  static const Duration hoverTransitionDuration = Duration(milliseconds: 200);
  static const Curve motionCurve = Curves.easeOutCubic;
}
