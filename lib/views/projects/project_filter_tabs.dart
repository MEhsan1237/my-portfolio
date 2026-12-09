import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/project_model.dart';
import '../../utils/constants.dart';
import 'project_constants.dart';
import 'project_filter_controller.dart';

/// Accessible, keyboard-navigable filter tabs for the Projects section.
class ProjectFilterTabs extends StatefulWidget {
  final ProjectFilterController controller;

  const ProjectFilterTabs({super.key, required this.controller});

  @override
  State<ProjectFilterTabs> createState() => _ProjectFilterTabsState();
}

class _ProjectFilterTabsState extends State<ProjectFilterTabs> {
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(
      ProjectFilter.values.length,
      (index) => FocusNode(debugLabel: 'project_tab_$index'),
    );
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _moveFocusAndSelect(int targetIndex) {
    final count = ProjectFilter.values.length;
    final wrappedIndex = (targetIndex % count + count) % count;
    _focusNodes[wrappedIndex].requestFocus();
    widget.controller.setFilter(ProjectFilter.values[wrappedIndex]);
  }

  KeyEventResult _handleTabKey(int index, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowRight) {
      _moveFocusAndSelect(index + 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft) {
      _moveFocusAndSelect(index - 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      _moveFocusAndSelect(0);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      _moveFocusAndSelect(ProjectFilter.values.length - 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
      widget.controller.setFilter(ProjectFilter.values[index]);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: 'Project category filter tabs',
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: ListenableBuilder(
            listenable: widget.controller,
            builder: (context, _) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(ProjectFilter.values.length, (index) {
                  final tabFilter = ProjectFilter.values[index];
                  final isSelected = widget.controller.filter == tabFilter;
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == ProjectFilter.values.length - 1 ? 0 : 10,
                    ),
                    child: _FilterTabPill(
                      label: tabFilter.label,
                      count: widget.controller.countFor(tabFilter),
                      isSelected: isSelected,
                      focusNode: _focusNodes[index],
                      onKeyEvent: (_, event) => _handleTabKey(index, event),
                      onPressed: () => widget.controller.setFilter(tabFilter),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FilterTabPill extends StatefulWidget {
  final String label;
  final int count;
  final bool isSelected;
  final FocusNode focusNode;
  final FocusOnKeyEventCallback onKeyEvent;
  final VoidCallback onPressed;

  const _FilterTabPill({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.focusNode,
    required this.onKeyEvent,
    required this.onPressed,
  });

  @override
  State<_FilterTabPill> createState() => _FilterTabPillState();
}

class _FilterTabPillState extends State<_FilterTabPill> {
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration = reduceMotion
        ? Duration.zero
        : ProjectSectionConstants.hoverTransitionDuration;

    final Color bgColor;
    if (widget.isSelected) {
      bgColor = AppColors.primary;
    } else if (_isHovered) {
      bgColor = AppColors.surface;
    } else {
      bgColor = AppColors.surface.withValues(alpha: 0.45);
    }

    final Color borderColor;
    if (_isFocused) {
      borderColor = AppColors.accent;
    } else if (widget.isSelected) {
      borderColor = AppColors.primary;
    } else if (_isHovered) {
      borderColor = Colors.white.withValues(alpha: 0.24);
    } else {
      borderColor = Colors.white.withValues(alpha: 0.12);
    }

    return Semantics(
      button: true,
      selected: widget.isSelected,
      label: '${widget.label} (${widget.count})',
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setState(() => _isFocused = focused),
        onKeyEvent: widget.onKeyEvent,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: duration,
              curve: ProjectSectionConstants.motionCurve,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: borderColor,
                  width: _isFocused ? 2.0 : 1.2,
                ),
                boxShadow: _isFocused
                    ? [
                        BoxShadow(
                          color: AppColors.accent.withValues(alpha: 0.35),
                          blurRadius: 8,
                        ),
                      ]
                    : const [],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.label,
                    style: AppStyles.navItem.copyWith(
                      fontSize: 13.5,
                      fontWeight:
                          widget.isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: widget.isSelected
                          ? Colors.white
                          : (_isHovered
                              ? Colors.white
                              : AppColors.textSecondary),
                    ),
                  ),
                  const SizedBox(width: 7),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: widget.isSelected
                          ? Colors.white.withValues(alpha: 0.2)
                          : Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${widget.count}',
                      style: AppStyles.detailLabel.copyWith(
                        fontSize: 10.5,
                        letterSpacing: 0,
                        color: widget.isSelected
                            ? Colors.white
                            : AppColors.textSecondary,
                      ),
                    ),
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
