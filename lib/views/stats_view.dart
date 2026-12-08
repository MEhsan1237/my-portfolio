import 'package:flutter/material.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:practice_web/utils/constants.dart';
import '../models/stat_model.dart';
import 'package:practice_web/view_models/stats_view_model.dart';

class StatsView extends StatelessWidget {
  final bool animate;
  final StatsViewModel viewModel = StatsViewModel();

  StatsView({super.key, this.animate = false});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool isMobile = size.width < 900;

    return isMobile
        ? Column(
            children: List.generate(viewModel.stats.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == viewModel.stats.length - 1
                      ? 0
                      : size.height * 0.015,
                ),
                child: _buildPremiumStatCard(
                  context,
                  viewModel.stats[index],
                  index,
                  true,
                  size,
                ),
              );
            }),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: viewModel.stats.asMap().entries.map((entry) {
              final int index = entry.key;
              final StatModel stat = entry.value;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == viewModel.stats.length - 1
                        ? 0
                        : size.width * 0.015,
                  ),
                  child: _buildPremiumStatCard(context, stat, index, false, size),
                ),
              );
            }).toList(),
          );
  }

  Widget _buildPremiumStatCard(
    BuildContext context,
    StatModel data,
    int index,
    bool isMobile,
    Size size,
  ) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;
    final int targetNumber =
        int.tryParse(data.value.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    final String suffix = data.value.replaceAll(RegExp(r'[0-9]'), '');

    return CustomHoverCard(
      highlightColor: data.color,
      animate: animate,
      delay: Duration(milliseconds: index * 80),
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 24 : 32,
        horizontal: 16,
      ),
      builder: (isHovered) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedScale(
            scale: (isHovered && !reduceMotion) ? 1.06 : 1.0,
            duration: duration,
            curve: AppMotion.easeOut,
            child: AnimatedContainer(
              duration: duration,
              curve: AppMotion.easeOut,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color:
                    isHovered ? data.color : data.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                boxShadow: isHovered
                    ? [
                        BoxShadow(
                          color: data.color.withValues(alpha: 0.35),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : const [],
              ),
              child: Icon(
                data.icon,
                color: isHovered ? Colors.white : data.color,
                size: 24,
              ),
            ),
          ),
          SizedBox(height: size.height * 0.02),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: animate ? 1.0 : 0.0),
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 900),
            curve: AppMotion.easeOut,
            builder: (context, value, _) {
              final int current = (value * targetNumber).round();
              return Text(
                "$current$suffix",
                style: AppStyles.heading.copyWith(
                  color: data.color,
                  fontSize: isMobile ? 32 : 36,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                  height: 1,
                ),
              );
            },
          ),
          SizedBox(height: size.height * 0.01),
          Text(
            data.label,
            textAlign: TextAlign.center,
            style: AppStyles.detailLabel.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
