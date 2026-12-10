import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/constants.dart';
import '../../view_models/skills_view_model.dart';
import '../components/custom_animations.dart';
import '../models/skill_model.dart';
import 'skills/skill_category_block.dart';
import 'skills/skill_reveal.dart';
import 'skills/skills_constants.dart';

class LanguagesView extends StatelessWidget {
  final bool animate;
  final SkillsViewModel viewModel = SkillsViewModel();

  LanguagesView({super.key, this.animate = false});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool isMobile = size.width < 900;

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
              const double spacing = 20.0;
              final double maxW = constraints.maxWidth;
              final int columns;
              if (maxW >= 1020) {
                columns = 4;
              } else if (maxW >= 540) {
                columns = 2;
              } else {
                columns = 1;
              }
              final double cardWidth =
                  (maxW - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                alignment: WrapAlignment.center,
                children: List.generate(viewModel.technicalStack.length, (index) {
                  return _skillCard(
                    context,
                    viewModel.technicalStack[index],
                    index,
                    cardWidth,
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
            viewModel.stackTag,
            style: AppStyles.sectionTag.copyWith(letterSpacing: 4),
          ),
        ),
        SizedBox(height: size.height * 0.016),
        Text(
          viewModel.stackTitle,
          textAlign: TextAlign.center,
          style: AppStyles.heading.copyWith(fontSize: 32),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            viewModel.stackSubtitle,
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

  Widget _skillCard(
    BuildContext context,
    SkillModel data,
    int index,
    double width,
  ) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return CustomHoverCard(
      highlightColor: data.color,
      animate: animate,
      delay: Duration(milliseconds: index * 45),
      width: width,
      padding: const EdgeInsets.all(22),
      builder: (isHovered) => TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: animate ? 1.0 : 0.0),
        duration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 800),
        curve: AppMotion.easeOut,
        builder: (context, value, _) {
          final int percent = (value * data.level * 100).round();
          return Column(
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
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isHovered
                          ? data.color.withValues(alpha: 0.22)
                          : data.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isHovered
                            ? data.color.withValues(alpha: 0.5)
                            : data.color.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Icon(
                      data.icon,
                      color: isHovered ? Colors.white : data.color,
                      size: 20,
                    ),
                  ),
                  if (data.category != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.07),
                        ),
                      ),
                      child: Text(
                        data.category!,
                        style: GoogleFonts.inter(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(
                      data.title,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight:
                            isHovered ? FontWeight.w700 : FontWeight.w600,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "$percent%",
                    style: GoogleFonts.inter(
                      color: isHovered
                          ? Colors.white
                          : data.color.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Stack(
                children: [
                  Container(
                    height: 5,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: value * data.level,
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            data.color,
                            data.color.withValues(alpha: 0.65),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: data.color.withValues(
                              alpha: isHovered ? 0.45 : 0.2,
                            ),
                            blurRadius: isHovered ? 8 : 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
