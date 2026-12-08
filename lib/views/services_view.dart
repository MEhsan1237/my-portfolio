import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:practice_web/utils/constants.dart';
import '../models/service_model.dart';
import 'package:practice_web/view_models/services_view_model.dart';

class ServicesView extends StatelessWidget {
  final bool animate;
  final ServicesViewModel viewModel = ServicesViewModel();

  ServicesView({super.key, this.animate = false});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool isMobile = size.width < 700;
    final bool isTablet = size.width < 1100 && size.width >= 700;

    return Container(
      padding: EdgeInsets.only(
        top: size.height * 0.06,
        bottom: 50,
        left: isMobile ? 20 : size.width * 0.08,
        right: isMobile ? 20 : size.width * 0.08,
      ),
      child: Column(
        children: [
          SectionAnimation(
            animate: animate,
            child: _buildHeader(size, isMobile),
          ),
          SizedBox(height: size.height * 0.06),
          LayoutBuilder(
            builder: (context, constraints) {
              const double spacing = 24.0;
              final double cardWidth;
              if (isMobile) {
                cardWidth = constraints.maxWidth;
              } else if (isTablet) {
                cardWidth = (constraints.maxWidth - spacing) / 2;
              } else {
                cardWidth = (constraints.maxWidth - spacing * 2) / 3;
              }

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                alignment: WrapAlignment.center,
                children: List.generate(viewModel.services.length, (index) {
                  return _ServiceCard(
                    data: viewModel.services[index],
                    width: cardWidth,
                    animate: animate,
                    delay: Duration(milliseconds: index * 55),
                  );
                }),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(Size size, bool isMobile) {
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
        SizedBox(height: size.height * 0.016),
        Text(
          viewModel.headerTitle,
          textAlign: TextAlign.center,
          style: AppStyles.heading.copyWith(fontSize: 32),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            viewModel.headerSubtitle,
            textAlign: TextAlign.center,
            style: AppStyles.body.copyWith(
              fontSize: isMobile ? 14 : 15.5,
              height: 1.6,
            ),
          ),
        ),
        SizedBox(height: size.height * 0.024),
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
}

class _ServiceCard extends StatelessWidget {
  final ServiceModel data;
  final double width;
  final bool animate;
  final Duration delay;

  const _ServiceCard({
    required this.data,
    required this.width,
    required this.animate,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return CustomHoverCard(
      highlightColor: data.color,
      animate: animate,
      delay: delay,
      width: width,
      padding: const EdgeInsets.all(28),
      builder: (isHovered) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: duration,
                curve: AppMotion.easeOut,
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isHovered
                      ? data.color
                      : data.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isHovered
                        ? data.color
                        : data.color.withValues(alpha: 0.25),
                  ),
                  boxShadow: isHovered
                      ? [
                          BoxShadow(
                            color: data.color.withValues(alpha: 0.32),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : const [],
                ),
                child: Icon(
                  data.icon,
                  color: isHovered ? Colors.white : data.color,
                  size: 20,
                ),
              ),
              Text(
                data.number,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: isHovered
                      ? data.color
                      : Colors.white.withValues(alpha: 0.22),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            data.title,
            style: AppStyles.subHeading.copyWith(fontSize: 19, height: 1.25),
          ),
          const SizedBox(height: 10),
          Text(
            data.description,
            style: AppStyles.body.copyWith(
              fontSize: 14,
              color: AppColors.textSecondary,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: data.tags
                .map(
                  (tag) => AnimatedContainer(
                    duration: duration,
                    curve: AppMotion.easeOut,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: isHovered
                          ? data.color.withValues(alpha: 0.1)
                          : Colors.white.withValues(alpha: 0.04),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isHovered
                            ? data.color.withValues(alpha: 0.3)
                            : Colors.white.withValues(alpha: 0.07),
                      ),
                    ),
                    child: Text(
                      tag,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isHovered
                            ? Colors.white.withValues(alpha: 0.9)
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
