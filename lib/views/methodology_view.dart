import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:practice_web/utils/constants.dart';
import '../models/skill_model.dart';
import 'package:practice_web/view_models/skills_view_model.dart';

class MethodologyView extends StatelessWidget {
  final bool animateCore;
  final Key? toolsKey;
  final bool animateTools;
  final SkillsViewModel viewModel = SkillsViewModel();

  MethodologyView({
    super.key,
    this.animateCore = false,
    this.toolsKey,
    this.animateTools = false,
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
            animate: animateCore,
            child: _buildHeader(size),
          ),
          SizedBox(height: size.height * 0.06),
          isMobile
              ? Column(
                  children: [
                    _buildSkillsList(
                      "Development",
                      viewModel.devSkills
                          .map((s) => _AnimatedSkillItem(
                                data: s,
                                animate: animateCore,
                              ))
                          .toList(),
                      size,
                      animateCore,
                      80,
                    ),
                    SizedBox(height: size.height * 0.04),
                    Container(
                      key: toolsKey,
                      child: _buildSkillsList(
                        "Tools & DB",
                        viewModel.toolSkills
                            .map((s) => _AnimatedSkillItem(
                                  data: s,
                                  animate: animateTools,
                                ))
                            .toList(),
                        size,
                        animateTools,
                        80,
                      ),
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildSkillsList(
                        "Core Development",
                        viewModel.devSkills
                            .map((s) => _AnimatedSkillItem(
                                  data: s,
                                  animate: animateCore,
                                ))
                            .toList(),
                        size,
                        animateCore,
                        80,
                      ),
                    ),
                    SizedBox(width: size.width * 0.06),
                    Expanded(
                      child: Container(
                        key: toolsKey,
                        child: _buildSkillsList(
                          "Tools & Infrastructure",
                          viewModel.toolSkills
                              .map((s) => _AnimatedSkillItem(
                                    data: s,
                                    animate: animateTools,
                                  ))
                              .toList(),
                          size,
                          animateTools,
                          160,
                        ),
                      ),
                    ),
                  ],
                ),
          SizedBox(height: size.height * 0.08),
          SectionAnimation(
            animate: animateTools,
            delay: const Duration(milliseconds: 200),
            child: _buildTechIcons(context, viewModel.technicalStack),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(Size size) {
    return Column(
      children: [
        Text(
          viewModel.headerTag,
          style: AppStyles.sectionTag.copyWith(fontSize: 14, letterSpacing: 4),
        ),
        SizedBox(height: size.height * 0.01),
        Text(
          viewModel.headerTitle,
          textAlign: TextAlign.center,
          style: AppStyles.heading.copyWith(fontSize: 32),
        ),
        SizedBox(height: size.height * 0.02),
        Container(
          height: 4,
          width: 60,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsList(
    String category,
    List<Widget> skills,
    Size size,
    bool animate,
    int delayMs,
  ) {
    return SectionAnimation(
      animate: animate,
      delay: Duration(milliseconds: delayMs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              category,
              style: AppStyles.subHeading.copyWith(fontSize: 22),
            ),
          ),
          SizedBox(height: size.height * 0.03),
          ...skills,
        ],
      ),
    );
  }

  Widget _buildTechIcons(
    BuildContext context,
    List<SkillModel> technicalStack,
  ) {
    return Wrap(
      spacing: 25,
      runSpacing: 25,
      alignment: WrapAlignment.center,
      children: List.generate(6, (index) {
        final skill = technicalStack[index];
        return _techIcon(context, skill.icon, skill.color);
      }),
    );
  }

  Widget _techIcon(BuildContext context, IconData icon, Color color) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return HoverItem(
      builder: (isHovered) => AnimatedScale(
        scale: (isHovered && !reduceMotion) ? 1.08 : 1.0,
        duration: duration,
        curve: AppMotion.easeOut,
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(
              color: isHovered
                  ? color.withValues(alpha: 0.55)
                  : color.withValues(alpha: 0.14),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: isHovered ? 0.22 : 0.06),
                blurRadius: isHovered ? 18 : 10,
              ),
            ],
          ),
          child: Icon(icon, color: isHovered ? Colors.white : color, size: 28),
        ),
      ),
    );
  }
}

class _AnimatedSkillItem extends StatelessWidget {
  final SkillModel data;
  final bool animate;

  const _AnimatedSkillItem({required this.data, required this.animate});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return HoverItem(
      builder: (isHovered) => AnimatedContainer(
        duration: duration,
        curve: AppMotion.easeOut,
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        transform: (isHovered && !reduceMotion)
            ? Matrix4.translationValues(0.0, -3.0, 0.0)
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: isHovered
              ? data.color.withValues(alpha: 0.06)
              : const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isHovered
                ? data.color.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.05),
            width: 1.5,
          ),
          boxShadow: isHovered
              ? [
                  BoxShadow(
                    color: data.color.withValues(alpha: 0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ]
              : const [],
        ),
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: animate ? 1.0 : 0.0),
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 800),
          curve: AppMotion.easeOut,
          builder: (context, progress, _) {
            final percent = (progress * data.level * 100).round();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AnimatedContainer(
                      duration: duration,
                      curve: AppMotion.easeOut,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isHovered
                            ? data.color.withValues(alpha: 0.12)
                            : Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        data.icon,
                        color: isHovered ? data.color : Colors.white54,
                        size: 20,
                      ),
                    ),
                    SizedBox(width: size.width * 0.016),
                    Expanded(
                      child: Text(
                        data.title,
                        style: GoogleFonts.inter(
                          color: isHovered ? Colors.white : Colors.white70,
                          fontWeight:
                              isHovered ? FontWeight.w700 : FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      "$percent%",
                      style: GoogleFonts.inter(
                        color: isHovered ? Colors.white : data.color,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.016),
                Stack(
                  children: [
                    Container(
                      height: 8,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: progress * data.level,
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              data.color,
                              data.color.withValues(alpha: 0.65),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: data.color.withValues(
                                alpha: isHovered ? 0.4 : 0.18,
                              ),
                              blurRadius: isHovered ? 10 : 5,
                              offset: const Offset(0, 2),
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
      ),
    );
  }
}
