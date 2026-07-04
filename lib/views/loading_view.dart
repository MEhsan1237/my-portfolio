import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:practice_web/utils/constants.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // "Loading" Text
          Text(
            "Loading",
            style: AppStyles.sectionTag.copyWith(
              fontSize: 16,
              letterSpacing: 8,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
          ).animate(onPlay: (c) => c.repeat())
           .fadeIn(duration: 1000.ms)
           .then()
           .fadeOut(duration: 1000.ms),

          const SizedBox(height: 20),

          // "Muhammad" Text
          Text(
            "MUHAMMAD",
            style: AppStyles.logo.copyWith(
              fontSize: 40,
              letterSpacing: 4,
              color: Colors.white,
            ),
          ).animate()
           .fadeIn(duration: 800.ms)
           .slideY(begin: 0.2, end: 0, curve: Curves.easeOutQuart),

          const SizedBox(height: 40),

          // Custom Modern Indicator
          SizedBox(
            width: 200,
            child: Stack(
              children: [
                // Track
                Container(
                  height: 2,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                // Progress
                Container(
                  height: 2,
                  width: 60,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.5),
                        blurRadius: 10,
                      )
                    ],
                  ),
                ).animate(onPlay: (c) => c.repeat())
                 .moveX(
                   begin: -60,
                   end: 200,
                   duration: 1500.ms,
                   curve: Curves.easeInOutExpo
                 ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
