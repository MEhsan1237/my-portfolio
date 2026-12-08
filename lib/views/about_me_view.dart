import 'package:flutter/material.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:practice_web/utils/constants.dart';
import 'stats_view.dart';
import '../view_models/about_view_model.dart';

class AboutMeView extends StatelessWidget {
  final bool animate;
  final Key? statsKey;
  final bool animateStats;
  final AboutViewModel viewModel = AboutViewModel();

  AboutMeView({
    super.key,
    this.animate = false,
    this.statsKey,
    this.animateStats = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool isMobile = size.width < 900;

    return Container(
      padding: EdgeInsets.only(
        top: size.height * 0.06,
        bottom: 50,
        left: isMobile ? 20 : size.width * 0.1,
        right: isMobile ? 20 : size.width * 0.1,
      ),
      child: Column(
        children: [
          SectionAnimation(
            animate: animate,
            child: _buildHeader(size),
          ),
          SizedBox(height: size.height * 0.04),
          isMobile
              ? Column(
                  children: [
                    _buildAboutImage(context, size),
                    SizedBox(height: size.height * 0.03),
                    _buildAboutContent(context, size),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 2, child: _buildAboutImage(context, size)),
                    SizedBox(width: size.width * 0.04),
                    Expanded(flex: 3, child: _buildAboutContent(context, size)),
                  ],
                ),
          SizedBox(height: 36 + size.height * 0.03),
          StatsView(
            key: statsKey,
            animate: animateStats,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(Size size) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            viewModel.headerTag,
            style: AppStyles.sectionTag.copyWith(letterSpacing: 4),
          ),
        ),
        SizedBox(height: size.height * 0.015),
        Text(
          viewModel.headerTitle,
          textAlign: TextAlign.center,
          style: AppStyles.heading.copyWith(fontSize: 32),
        ),
        SizedBox(height: size.height * 0.02),
        Container(
          height: 4,
          width: 40,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildAboutImage(BuildContext context, Size size) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return SectionAnimation(
      animate: animate,
      delay: const Duration(milliseconds: 100),
      child: HoverItem(
        builder: (isHovered) => Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Main Image Card with Subtle Tech Border
            AnimatedContainer(
              duration: duration,
              curve: AppMotion.easeOut,
              width: 280,
              height: 400,
              padding: const EdgeInsets.all(2),
              transform: (isHovered && !reduceMotion)
                  ? Matrix4.translationValues(0.0, -4.0, 0.0)
                  : Matrix4.identity(),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  colors: isHovered
                      ? [AppColors.primary, AppColors.accent, AppColors.secondary]
                      : [
                          Colors.white.withValues(alpha: 0.12),
                          Colors.white.withValues(alpha: 0.05),
                        ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isHovered
                        ? AppColors.primary.withValues(alpha: 0.25)
                        : Colors.black.withValues(alpha: 0.25),
                    blurRadius: isHovered ? 32 : 18,
                    offset: Offset(0, isHovered ? 12 : 8),
                  ),
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    children: [
                      AnimatedScale(
                        scale: (isHovered && !reduceMotion) ? 1.03 : 1.0,
                        duration: duration,
                        curve: AppMotion.easeOut,
                        child: Image.asset(
                          viewModel.aboutImage,
                          fit: BoxFit.cover,
                          height: double.infinity,
                          width: double.infinity,
                          cacheWidth: 560,
                          gaplessPlayback: true,
                          filterQuality: FilterQuality.medium,
                        ),
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              isHovered
                                  ? AppColors.primary.withValues(alpha: 0.22)
                                  : Colors.black.withValues(alpha: 0.35),
                            ],
                          ),
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Experience Badge
            Positioned(
              bottom: 30,
              left: -30,
              child: AnimatedContainer(
                duration: duration,
                curve: AppMotion.easeOut,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                decoration: BoxDecoration(
                  color: AppColors.surface.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isHovered
                        ? AppColors.accent.withValues(alpha: 0.45)
                        : Colors.white.withValues(alpha: 0.12),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      viewModel.experienceYears,
                      style: AppStyles.heading.copyWith(
                        fontSize: 30,
                        color: AppColors.accent,
                      ),
                    ),
                    Text(
                      "Years Exp",
                      style: AppStyles.body.copyWith(
                        fontSize: 11,
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            _techCorner(
              top: -12,
              left: -12,
              isHovered: isHovered,
              rotation: 0,
              duration: duration,
            ),
            _techCorner(
              bottom: -12,
              right: -12,
              isHovered: isHovered,
              rotation: 2,
              duration: duration,
            ),
          ],
        ),
      ),
    );
  }

  Widget _techCorner({
    double? top,
    double? left,
    double? right,
    double? bottom,
    required bool isHovered,
    required int rotation,
    required Duration duration,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: RotatedBox(
        quarterTurns: rotation,
        child: AnimatedOpacity(
          duration: duration,
          opacity: isHovered ? 1.0 : 0.0,
          child: Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.accent, width: 2.5),
                left: BorderSide(color: AppColors.accent, width: 2.5),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAboutContent(BuildContext context, Size size) {
    final bool isMobile = size.width < 900;

    return SectionAnimation(
      animate: animate,
      delay: const Duration(milliseconds: 160),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Column(
          crossAxisAlignment:
              isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            Text(
              viewModel.mainTitle,
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: AppStyles.subHeading.copyWith(
                fontSize: isMobile ? 22 : 26,
                color: Colors.white,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              viewModel.description,
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: AppStyles.body.copyWith(
                fontSize: isMobile ? 15 : 16,
                height: 1.7,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            Column(
              crossAxisAlignment: isMobile
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: viewModel.highlights
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        mainAxisSize:
                            isMobile ? MainAxisSize.min : MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: AppColors.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: "${item.label}: ",
                                    style: AppStyles.navItem.copyWith(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  TextSpan(
                                    text: item.detail,
                                    style: AppStyles.body.copyWith(
                                      fontSize: 14.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              textAlign:
                                  isMobile ? TextAlign.center : TextAlign.start,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
