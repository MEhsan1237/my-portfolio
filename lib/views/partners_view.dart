import 'package:flutter/material.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:practice_web/utils/constants.dart';
import '../models/partner_model.dart';
import '../view_models/partners_view_model.dart';

class PartnersView extends StatefulWidget {
  final bool animate;
  const PartnersView({super.key, this.animate = false});

  @override
  State<PartnersView> createState() => _PartnersViewState();
}

class _PartnersViewState extends State<PartnersView>
    with SingleTickerProviderStateMixin {
  static const double _itemWidth = 230.0;

  final PartnersViewModel viewModel = PartnersViewModel();
  late final AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 26),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncMarquee();
  }

  @override
  void didUpdateWidget(covariant PartnersView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncMarquee();
  }

  void _syncMarquee() {
    final reduceMotion = AppMotion.reduceMotion(context);
    if (reduceMotion || !widget.animate || _isHovered) {
      if (_controller.isAnimating) _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool reduceMotion = AppMotion.reduceMotion(context);

    return SectionAnimation(
      animate: widget.animate,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 40),
        margin: EdgeInsets.only(bottom: size.height * 0.08),
        child: reduceMotion
            ? Wrap(
                spacing: 24,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: viewModel.partners
                    .map((p) => _buildPartnerItem(context, p))
                    .toList(),
              )
            : MouseRegion(
                onEnter: (_) {
                  _isHovered = true;
                  _syncMarquee();
                },
                onExit: (_) {
                  _isHovered = false;
                  _syncMarquee();
                },
                child: RepaintBoundary(
                  child: Column(
                    children: [
                      _buildMarqueeRow(context, reverse: false),
                      SizedBox(height: size.height * 0.03),
                      _buildMarqueeRow(context, reverse: true),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildMarqueeRow(BuildContext context, {required bool reverse}) {
    final partners = viewModel.partners;
    final double cycleWidth = partners.length * _itemWidth;
    final rowItems = [
      for (int copy = 0; copy < 3; copy++)
        for (final partner in partners)
          SizedBox(
            width: _itemWidth,
            child: Center(child: _buildPartnerItem(context, partner)),
          ),
    ];

    return ClipRect(
      child: SizedBox(
        height: 56,
        width: double.infinity,
        child: OverflowBox(
          minWidth: 0,
          maxWidth: double.infinity,
          alignment: Alignment.centerLeft,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final double dx = reverse
                  ? (_controller.value - 1.0) * cycleWidth
                  : -_controller.value * cycleWidth;
              return Transform.translate(
                offset: Offset(dx, 0),
                child: child,
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: rowItems,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPartnerItem(BuildContext context, PartnerModel partner) {
    final duration = AppMotion.reduceMotion(context)
        ? Duration.zero
        : AppMotion.hoverDuration;

    return HoverItem(
      builder: (isHovered) => AnimatedContainer(
        duration: duration,
        curve: AppMotion.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              partner.icon,
              color: isHovered
                  ? partner.color
                  : partner.color.withValues(alpha: 0.4),
              size: 22,
            ),
            const SizedBox(width: 14),
            Text(
              partner.name,
              style: AppStyles.navItem.copyWith(
                color: isHovered
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.4),
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
