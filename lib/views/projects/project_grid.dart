import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/project_model.dart';
import '../../utils/constants.dart';
import 'project_card.dart';
import 'project_constants.dart';
import 'project_filter_controller.dart';

/// Responsive projects grid (3 cols desktop, 2 cols tablet, 1 col mobile)
/// with smooth filter crossfade, staggered reveal, empty state, and See More toggle.
class ProjectGrid extends StatelessWidget {
  final ProjectFilterController controller;
  final bool animate;

  const ProjectGrid({
    super.key,
    required this.controller,
    required this.animate,
  });

  int _columnCountForWidth(double width) {
    if (width >= ProjectSectionConstants.desktopBreakpoint) return 3;
    if (width >= ProjectSectionConstants.tabletBreakpoint) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final items = controller.visible;

        return Column(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = _columnCountForWidth(constraints.maxWidth);

                return AnimatedSize(
                  duration: reduceMotion
                      ? Duration.zero
                      : ProjectSectionConstants.filterSwitchDuration,
                  curve: ProjectSectionConstants.motionCurve,
                  alignment: Alignment.topCenter,
                  child: AnimatedSwitcher(
                    duration: reduceMotion
                        ? Duration.zero
                        : ProjectSectionConstants.filterSwitchDuration,
                    switchInCurve: ProjectSectionConstants.motionCurve,
                    switchOutCurve: ProjectSectionConstants.motionCurve,
                    layoutBuilder: (currentChild, previousChildren) {
                      return Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ...previousChildren,
                          if (currentChild != null) currentChild,
                        ],
                      );
                    },
                    child: items.isEmpty
                        ? _EmptyFilterState(
                            key: ValueKey(
                              'empty_${controller.filter.queryValue}',
                            ),
                          )
                        : _ResponsiveCardRows(
                            key: ValueKey(
                              'grid_${controller.filter.queryValue}',
                            ),
                            items: items,
                            columns: columns,
                            animate: animate,
                            isExpanded: controller.isExpanded,
                          ),
                  ),
                );
              },
            ),
            if (controller.hasMore || controller.canShowLess) ...[
              const SizedBox(height: 32),
              _SeeMoreButton(controller: controller),
            ],
          ],
        );
      },
    );
  }
}

class _ResponsiveCardRows extends StatelessWidget {
  final List<ProjectModel> items;
  final int columns;
  final bool animate;
  final bool isExpanded;

  const _ResponsiveCardRows({
    super.key,
    required this.items,
    required this.columns,
    required this.animate,
    required this.isExpanded,
  });

  Widget _buildAnimatedCard(ProjectModel project, int itemIndex) {
    final isNewlyRevealed = isExpanded &&
        itemIndex >= ProjectSectionConstants.initialVisibleCount;
    final staggerIndex = isNewlyRevealed
        ? itemIndex - ProjectSectionConstants.initialVisibleCount
        : itemIndex;

    return _StaggerFadeUp(
      key: ValueKey(isNewlyRevealed ? '${project.id}_more' : project.id),
      animate: animate,
      delay: ProjectSectionConstants.mountStaggerStep * (staggerIndex % 6),
      child: ProjectCard(
        project: project,
        stretchBody: columns > 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double spacing = ProjectSectionConstants.gridSpacing;

    if (columns == 1) {
      return Column(
        children: List.generate(items.length, (index) {
          return Padding(
            padding: EdgeInsets.only(bottom: index == items.length - 1 ? 0 : spacing),
            child: _buildAnimatedCard(items[index], index),
          );
        }),
      );
    }

    final int rowCount = (items.length / columns).ceil();

    return Column(
      children: List.generate(rowCount, (rowIndex) {
        final start = rowIndex * columns;
        final end = (start + columns).clamp(0, items.length);

        return Padding(
          padding: EdgeInsets.only(bottom: rowIndex == rowCount - 1 ? 0 : spacing),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int colIndex = 0; colIndex < columns; colIndex++) ...[
                  if (colIndex > 0) const SizedBox(width: spacing),
                  Expanded(
                    child: (start + colIndex) < end
                        ? _buildAnimatedCard(
                            items[start + colIndex],
                            start + colIndex,
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _StaggerFadeUp extends StatefulWidget {
  final Widget child;
  final bool animate;
  final Duration delay;

  const _StaggerFadeUp({
    super.key,
    required this.child,
    required this.animate,
    required this.delay,
  });

  @override
  State<_StaggerFadeUp> createState() => _StaggerFadeUpState();
}

class _StaggerFadeUpState extends State<_StaggerFadeUp>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curved;
  Timer? _timer;
  bool _triggered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: ProjectSectionConstants.mountRevealDuration,
    );
    _curved = CurvedAnimation(
      parent: _controller,
      curve: ProjectSectionConstants.motionCurve,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) {
      _timer?.cancel();
      _controller.value = 1.0;
      _triggered = true;
    } else if (widget.animate && !_triggered) {
      _start();
    }
  }

  @override
  void didUpdateWidget(covariant _StaggerFadeUp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_triggered) {
      final reduceMotion =
          MediaQuery.maybeDisableAnimationsOf(context) ?? false;
      if (reduceMotion) {
        _controller.value = 1.0;
        _triggered = true;
      } else {
        _start();
      }
    }
  }

  void _start() {
    _triggered = true;
    if (widget.delay <= Duration.zero) {
      _controller.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion) return widget.child;

    return AnimatedBuilder(
      animation: _curved,
      child: widget.child,
      builder: (context, child) {
        final t = _curved.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1.0 - t) * 14.0),
            child: child,
          ),
        );
      },
    );
  }
}

class _EmptyFilterState extends StatelessWidget {
  const _EmptyFilterState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(
          ProjectSectionConstants.cardBorderRadius,
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.layers_clear_outlined,
            size: 32,
            color: AppColors.textSecondary.withValues(alpha: 0.7),
          ),
          const SizedBox(height: 12),
          Text(
            'No projects in this category yet.',
            textAlign: TextAlign.center,
            style: AppStyles.body.copyWith(
              fontSize: 15,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SeeMoreButton extends StatefulWidget {
  final ProjectFilterController controller;

  const _SeeMoreButton({required this.controller});

  @override
  State<_SeeMoreButton> createState() => _SeeMoreButtonState();
}

class _SeeMoreButtonState extends State<_SeeMoreButton> {
  bool _isHovered = false;
  bool _isFocused = false;

  void _toggle() {
    if (widget.controller.isExpanded) {
      widget.controller.showLess();
    } else {
      widget.controller.showMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration = reduceMotion
        ? Duration.zero
        : ProjectSectionConstants.hoverTransitionDuration;
    final isExpanded = widget.controller.isExpanded;
    final label = isExpanded
        ? 'Show Less'
        : 'See More (${widget.controller.remainingCount})';

    return Semantics(
      button: true,
      label: label,
      child: Focus(
        onFocusChange: (focused) => setState(() => _isFocused = focused),
        onKeyEvent: (_, event) {
          if (event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.space)) {
            _toggle();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTap: _toggle,
            child: AnimatedContainer(
              duration: duration,
              curve: ProjectSectionConstants.motionCurve,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              transform: (_isHovered && !reduceMotion)
                  ? Matrix4.translationValues(0.0, -2.0, 0.0)
                  : Matrix4.identity(),
              decoration: BoxDecoration(
                color: _isHovered
                    ? AppColors.primary.withValues(alpha: 0.16)
                    : AppColors.surface.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: _isFocused
                      ? AppColors.accent
                      : (_isHovered
                          ? AppColors.primary.withValues(alpha: 0.6)
                          : Colors.white.withValues(alpha: 0.14)),
                  width: _isFocused ? 2.0 : 1.2,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: AppStyles.navItem.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
