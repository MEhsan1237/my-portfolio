import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';

/// Shared motion tokens for consistent, subtle, production-grade transitions.
class AppMotion {
  static const Duration revealDuration = Duration(milliseconds: 450);
  static const Duration hoverDuration = Duration(milliseconds: 220);
  static const Duration shortDuration = Duration(milliseconds: 180);
  static const Curve easeOut = Curves.easeOutCubic;
  static const double revealTranslateY = 16.0;

  static bool reduceMotion(BuildContext context) {
    return MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  }
}

class HoverItem extends StatefulWidget {
  final Widget Function(bool isHovered) builder;
  const HoverItem({super.key, required this.builder});

  @override
  State<HoverItem> createState() => _HoverItemState();
}

class _HoverItemState extends State<HoverItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        if (!_isHovered) setState(() => _isHovered = true);
      },
      onExit: (_) {
        if (_isHovered) setState(() => _isHovered = false);
      },
      cursor: SystemMouseCursors.click,
      child: widget.builder(_isHovered),
    );
  }
}

/// Reveals a section or card once with a subtle GPU-composited fade + translate.
/// Respects system reduced-motion preferences.
class SectionAnimation extends StatefulWidget {
  final Widget child;
  final bool animate;
  final Duration delay;

  const SectionAnimation({
    super.key,
    required this.child,
    required this.animate,
    this.delay = Duration.zero,
  });

  @override
  State<SectionAnimation> createState() => _SectionAnimationState();
}

class _SectionAnimationState extends State<SectionAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curvedAnimation;
  Timer? _delayTimer;
  bool _hasTriggered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.revealDuration,
    );
    _curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: AppMotion.easeOut,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduceMotion(context)) {
      _delayTimer?.cancel();
      _controller.value = 1.0;
      _hasTriggered = true;
    } else if (widget.animate && !_hasTriggered) {
      _trigger();
    }
  }

  @override
  void didUpdateWidget(covariant SectionAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_hasTriggered) {
      if (AppMotion.reduceMotion(context)) {
        _controller.value = 1.0;
        _hasTriggered = true;
      } else {
        _trigger();
      }
    }
  }

  void _trigger() {
    _hasTriggered = true;
    if (widget.delay <= Duration.zero) {
      _controller.forward();
    } else {
      // Cap stagger delay so lower items never feel sluggish.
      final cappedDelay = widget.delay > const Duration(milliseconds: 350)
          ? const Duration(milliseconds: 350)
          : widget.delay;
      _delayTimer = Timer(cappedDelay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (AppMotion.reduceMotion(context)) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _curvedAnimation,
      child: widget.child,
      builder: (context, child) {
        final t = _curvedAnimation.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1.0 - t) * AppMotion.revealTranslateY),
            child: child,
          ),
        );
      },
    );
  }
}

class CustomHoverCard extends StatelessWidget {
  final Widget child;
  final Widget Function(bool isHovered)? builder;
  final Color highlightColor;
  final bool animate;
  final Duration delay;
  final EdgeInsets? padding;
  final double? width;
  final bool liftUp;

  const CustomHoverCard({
    super.key,
    this.child = const SizedBox.shrink(),
    this.builder,
    required this.highlightColor,
    this.animate = true,
    this.delay = Duration.zero,
    this.padding,
    this.width,
    this.liftUp = true,
  });

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return SectionAnimation(
      animate: animate,
      delay: delay,
      child: HoverItem(
        builder: (isHovered) => AnimatedContainer(
          duration: duration,
          curve: AppMotion.easeOut,
          width: width,
          padding: padding ?? const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isHovered
                  ? highlightColor.withValues(alpha: 0.45)
                  : Colors.white.withValues(alpha: 0.06),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: isHovered
                    ? highlightColor.withValues(alpha: 0.14)
                    : Colors.black.withValues(alpha: 0.2),
                blurRadius: isHovered ? 24 : 14,
                offset: Offset(0, isHovered ? 10 : 6),
              ),
            ],
          ),
          transform: (liftUp && isHovered && !reduceMotion)
              ? Matrix4.translationValues(0.0, -4.0, 0.0)
              : Matrix4.identity(),
          child: builder != null ? builder!(isHovered) : child,
        ),
      ),
    );
  }
}

/// Shared accessible social icon button with consistent brand hover feedback.
class SocialIconButton extends StatelessWidget {
  final IconData icon;
  final String url;
  final Color brandColor;
  final String? tooltip;
  final double size;
  final double iconSize;

  const SocialIconButton({
    super.key,
    required this.icon,
    required this.url,
    required this.brandColor,
    this.tooltip,
    this.size = 46,
    this.iconSize = 18,
  });

  Future<void> _launch() async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    final button = HoverItem(
      builder: (isHovered) => GestureDetector(
        onTap: _launch,
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.easeOut,
          width: size,
          height: size,
          transform: (isHovered && !reduceMotion)
              ? Matrix4.translationValues(0.0, -3.0, 0.0)
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: isHovered ? brandColor : AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isHovered
                  ? brandColor
                  : Colors.white.withValues(alpha: 0.08),
              width: 1.2,
            ),
            boxShadow: isHovered
                ? [
                    BoxShadow(
                      color: brandColor.withValues(alpha: 0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
          ),
          child: Center(
            child: Icon(icon, color: Colors.white, size: iconSize),
          ),
        ),
      ),
    );

    if (tooltip != null && tooltip!.isNotEmpty) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}
