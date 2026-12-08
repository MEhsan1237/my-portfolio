import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:practice_web/utils/constants.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import '../view_models/home_view_model.dart';

class HomeView extends StatelessWidget {
  final HomeViewModel viewModel = HomeViewModel();

  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool isMobile = size.width < 900;

    return Container(
      constraints: BoxConstraints(minHeight: size.height),
      width: double.infinity,
      padding: EdgeInsets.only(
        top: isMobile ? 120 : 140,
        left: isMobile ? 20 : size.width * 0.1,
        right: isMobile ? 20 : size.width * 0.1,
        bottom: 50,
      ),
      child: isMobile
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildProfileImage(context, size),
                SizedBox(height: size.height * 0.04),
                _buildTextContent(context, true, size),
                SizedBox(height: size.height * 0.04),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 3, child: _buildTextContent(context, false, size)),
                const SizedBox(width: 40),
                Expanded(flex: 2, child: _buildProfileImage(context, size)),
              ],
            ),
    );
  }

  Widget _buildTextContent(BuildContext context, bool centered, Size size) {
    final bool reduceMotion = AppMotion.reduceMotion(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Availability Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF10B981).withValues(alpha: 0.5),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Text(
                viewModel.greeting,
                style: AppStyles.sectionTag.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                  letterSpacing: 1.6,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: size.height * 0.024),

        // Hero Name
        GradientText(
          viewModel.name,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: AppStyles.heroName.copyWith(
            fontSize: centered ? 36 : 56,
          ),
          colors: const [
            AppColors.primary,
            AppColors.secondary,
            AppColors.accent,
          ],
        ),
        SizedBox(height: size.height * 0.016),

        // Role Typewriter
        Wrap(
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              "I'm a ",
              style: AppStyles.subHeading.copyWith(
                fontSize: centered ? 20 : 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (reduceMotion)
              Text(
                viewModel.titles.first,
                style: AppStyles.subHeading.copyWith(
                  fontSize: centered ? 20 : 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                  letterSpacing: 1.0,
                ),
              )
            else
              DefaultTextStyle(
                style: AppStyles.subHeading.copyWith(
                  fontSize: centered ? 20 : 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                  letterSpacing: 1.0,
                ),
                child: AnimatedTextKit(
                  repeatForever: true,
                  pause: const Duration(milliseconds: 1200),
                  animatedTexts: viewModel.titles
                      .map(
                        (title) => TypewriterAnimatedText(
                          title,
                          cursor: '|',
                          speed: const Duration(milliseconds: 85),
                        ),
                      )
                      .toList(),
                ),
              ),
          ],
        ),
        SizedBox(height: size.height * 0.022),

        // Bio / Value Proposition
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Text(
            viewModel.description,
            textAlign: centered ? TextAlign.center : TextAlign.start,
            style: AppStyles.body.copyWith(
              fontSize: centered ? 15 : 17,
              height: 1.7,
            ),
          ),
        ),
        SizedBox(height: size.height * 0.024),

        // Core Focus Pills
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          children: viewModel.highlights
              .map(
                (item) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.04),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Text(
                    item,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        SizedBox(height: size.height * 0.036),

        // Primary CTA + Social Icon Buttons
        _buildActionButtons(context, centered, size),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context, bool centered, Size size) {
    final bool showDivider = size.width >= 520;
    return Wrap(
      spacing: 14,
      runSpacing: 14,
      alignment: centered ? WrapAlignment.center : WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _buildButton(
          context,
          "Download CV",
          Icons.download_rounded,
          onTap: viewModel.downloadCV,
        ),
        if (showDivider)
          Container(
            width: 1,
            height: 28,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            color: Colors.white.withValues(alpha: 0.12),
          ),
        ...viewModel.socials.map(
          (social) => SocialIconButton(
            icon: social.icon,
            url: social.url,
            brandColor: social.color,
            tooltip: social.label,
            size: 48,
            iconSize: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildButton(
    BuildContext context,
    String label,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return HoverItem(
      builder: (isHovered) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.easeOut,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          transform: (isHovered && !reduceMotion)
              ? Matrix4.translationValues(0.0, -3.0, 0.0)
              : Matrix4.identity(),
          decoration: BoxDecoration(
            gradient: isHovered
                ? const LinearGradient(
                    colors: [AppColors.accent, AppColors.primary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary
                    .withValues(alpha: isHovered ? 0.45 : 0.28),
                blurRadius: isHovered ? 18 : 12,
                offset: Offset(0, isHovered ? 8 : 5),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Text(
                label,
                style: AppStyles.navItem.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context, Size size) {
    final double imgSize = size.width < 600 ? 270 : 390;
    final int decodeWidth = (imgSize * 2).toInt();
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return HoverItem(
      builder: (isHovered) => Stack(
        alignment: Alignment.center,
        children: [
          // Ambient radial glow behind portrait
          Container(
            width: imgSize * 0.85,
            height: imgSize * 0.85,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.22),
                  blurRadius: 80,
                  spreadRadius: 16,
                ),
                BoxShadow(
                  color: AppColors.secondary.withValues(alpha: 0.18),
                  blurRadius: 80,
                  spreadRadius: 16,
                ),
              ],
            ),
          ),

          // Refined gradient ring frame
          AnimatedScale(
            scale: (isHovered && !reduceMotion) ? 1.02 : 1.0,
            duration: duration,
            curve: AppMotion.easeOut,
            child: Container(
              width: imgSize,
              height: imgSize,
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: isHovered
                      ? const [
                          AppColors.accent,
                          AppColors.primary,
                          AppColors.secondary,
                        ]
                      : [
                          AppColors.primary.withValues(alpha: 0.6),
                          AppColors.secondary.withValues(alpha: 0.45),
                          AppColors.accent.withValues(alpha: 0.5),
                        ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 28,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    viewModel.profileImage,
                    fit: BoxFit.cover,
                    cacheWidth: decodeWidth,
                    gaplessPlayback: true,
                    filterQuality: FilterQuality.medium,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
