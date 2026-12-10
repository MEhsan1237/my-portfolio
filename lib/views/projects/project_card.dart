import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/project_model.dart';
import '../../utils/constants.dart';
import 'project_constants.dart';

/// Production project card scoped solely to the Projects section.
/// The card itself is non-interactive; only explicit Live/Repo icon links trigger navigation.
class ProjectCard extends StatefulWidget {
  final ProjectModel project;
  final bool stretchBody;

  const ProjectCard({
    super.key,
    required this.project,
    this.stretchBody = false,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration = reduceMotion
        ? Duration.zero
        : ProjectSectionConstants.hoverTransitionDuration;

    final visibleTags = widget.project.tags
        .take(ProjectSectionConstants.maxTagsShown)
        .toList(growable: false);
    final overflowCount =
        widget.project.tags.length - ProjectSectionConstants.maxTagsShown;

    return Semantics(
      container: true,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: duration,
          curve: ProjectSectionConstants.motionCurve,
          transform: (_isHovered && !reduceMotion)
              ? Matrix4.translationValues(
                  0.0,
                  ProjectSectionConstants.cardHoverLiftY,
                  0.0,
                )
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(
              ProjectSectionConstants.cardBorderRadius,
            ),
            border: Border.all(
              color: _isHovered
                  ? AppColors.primary.withValues(alpha: 0.45)
                  : Colors.white.withValues(alpha: 0.08),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? AppColors.primary.withValues(alpha: 0.14)
                    : Colors.black.withValues(alpha: 0.22),
                blurRadius: _isHovered ? 22 : 12,
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize:
                widget.stretchBody ? MainAxisSize.max : MainAxisSize.min,
            children: [
              // Uniform 16:10 Thumbnail with crisp bottom edge
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(
                    ProjectSectionConstants.cardBorderRadius - 1,
                  ),
                ),
                child: AspectRatio(
                  aspectRatio: ProjectSectionConstants.thumbnailAspectRatio,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const ColoredBox(color: AppColors.background),
                      ClipRect(
                        child: AnimatedScale(
                          scale: (_isHovered && !reduceMotion)
                              ? ProjectSectionConstants.imageHoverScale
                              : 1.0,
                          duration: duration,
                          curve: ProjectSectionConstants.motionCurve,
                          child: Image.asset(
                            widget.project.image,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            alignment: widget.project.imageAlignment,
                            cacheWidth: 640,
                            gaplessPlayback: true,
                            filterQuality: FilterQuality.medium,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 1,
                        child: ColoredBox(
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Body (fills remaining row height when multi-column)
              if (widget.stretchBody)
                Expanded(child: _buildBody(visibleTags, overflowCount))
              else
                _buildBody(visibleTags, overflowCount),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(List<String> visibleTags, int overflowCount) {
    return Padding(
      padding: const EdgeInsets.all(ProjectSectionConstants.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: widget.stretchBody ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    widget.project.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.projectTitle.copyWith(
                      fontSize: 18.5,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildActionLinks(),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 42,
            child: Text(
              widget.project.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.body.copyWith(
                fontSize: 13.5,
                height: 1.55,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          if (widget.stretchBody) const Spacer(),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tag in visibleTags) _TechChip(label: tag),
              if (overflowCount > 0)
                _TechChip(label: '+$overflowCount', muted: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionLinks() {
    final hasLive =
        widget.project.liveUrl != null && widget.project.liveUrl!.isNotEmpty;
    final hasRepo =
        widget.project.repoUrl != null && widget.project.repoUrl!.isNotEmpty;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasRepo)
          _CardIconLink(
            icon: FontAwesomeIcons.github,
            url: widget.project.repoUrl!,
            tooltip: 'View repository for ${widget.project.title}',
          ),
        if (hasRepo && hasLive) const SizedBox(width: 6),
        if (hasLive)
          _CardIconLink(
            icon: Icons.open_in_new_rounded,
            url: widget.project.liveUrl!,
            tooltip: 'Open live demo for ${widget.project.title}',
          ),
      ],
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  final bool muted;

  const _TechChip({required this.label, this.muted = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: muted
            ? Colors.white.withValues(alpha: 0.05)
            : AppColors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: muted
              ? Colors.white.withValues(alpha: 0.08)
              : AppColors.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Text(
        label,
        style: AppStyles.tagStyle.copyWith(
          fontSize: 10.5,
          color: muted ? AppColors.textSecondary : AppColors.primary,
        ),
      ),
    );
  }
}

class _CardIconLink extends StatefulWidget {
  final IconData icon;
  final String url;
  final String tooltip;

  const _CardIconLink({
    required this.icon,
    required this.url,
    required this.tooltip,
  });

  @override
  State<_CardIconLink> createState() => _CardIconLinkState();
}

class _CardIconLinkState extends State<_CardIconLink> {
  bool _isHovered = false;
  bool _isFocused = false;

  Future<void> _openUrl() async {
    final uri = Uri.parse(widget.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration = reduceMotion
        ? Duration.zero
        : ProjectSectionConstants.hoverTransitionDuration;

    return Tooltip(
      message: widget.tooltip,
      child: Semantics(
        link: true,
        label: widget.tooltip,
        child: Focus(
          onFocusChange: (focused) => setState(() => _isFocused = focused),
          onKeyEvent: (_, event) {
            if (event is KeyDownEvent &&
                (event.logicalKey == LogicalKeyboardKey.enter ||
                    event.logicalKey == LogicalKeyboardKey.space)) {
              _openUrl();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _isHovered = true),
            onExit: (_) => setState(() => _isHovered = false),
            child: GestureDetector(
              onTap: _openUrl,
              child: AnimatedContainer(
                duration: duration,
                curve: ProjectSectionConstants.motionCurve,
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: _isHovered
                      ? AppColors.primary.withValues(alpha: 0.2)
                      : AppColors.background.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _isFocused
                        ? AppColors.accent
                        : (_isHovered
                            ? AppColors.primary.withValues(alpha: 0.5)
                            : Colors.white.withValues(alpha: 0.1)),
                    width: _isFocused ? 2.0 : 1.0,
                  ),
                ),
                child: Icon(
                  widget.icon,
                  size: 15,
                  color: _isHovered ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
