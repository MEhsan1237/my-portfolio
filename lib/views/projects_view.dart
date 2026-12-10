import 'package:flutter/material.dart';
import '../components/custom_animations.dart';
import '../models/project_model.dart';
import '../utils/constants.dart';
import '../view_models/projects_view_model.dart';
import 'projects/project_constants.dart';
import 'projects/project_filter_controller.dart';
import 'projects/project_filter_tabs.dart';
import 'projects/project_grid.dart';
import 'projects/project_url_sync.dart';


class ProjectsView extends StatefulWidget {
  final bool animateRow1;
  final Key? row2Key;
  final bool animateRow2;
  final Key? row3Key;
  final bool animateRow3;

  const ProjectsView({
    super.key,
    this.animateRow1 = false,
    this.row2Key,
    this.animateRow2 = false,
    this.row3Key,
    this.animateRow3 = false,
  });

  @override
  State<ProjectsView> createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State<ProjectsView> {
  final ProjectsViewModel _viewModel = const ProjectsViewModel();
  late final ProjectFilterController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ProjectFilterController(
      projects: _viewModel.projects,
      initialFilter: ProjectFilter.all,
    );
    replaceFilterQueryParam(ProjectFilter.all.queryValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bool isMobile = size.width < ProjectSectionConstants.tabletBreakpoint;

    return Semantics(
      container: true,
      label: 'Highlighted Projects section',
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(
          top: size.height * 0.06,
          bottom: 50,
          left: isMobile ? 20 : size.width * 0.05,
          right: isMobile ? 20 : size.width * 0.05,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: ProjectSectionConstants.maxSectionWidth,
            ),
            child: Column(
              children: [
                SectionAnimation(
                  animate: widget.animateRow1,
                  child: _buildHeader(size),
                ),
                const SizedBox(height: 32),
                SectionAnimation(
                  animate: widget.animateRow1,
                  delay: const Duration(milliseconds: 80),
                  child: ProjectFilterTabs(controller: _controller),
                ),
                const SizedBox(height: 36),
                ProjectGrid(
                  controller: _controller,
                  animate: widget.animateRow1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Size size) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'PORTFOLIO',
            style: AppStyles.sectionTag.copyWith(letterSpacing: 4),
          ),
        ),
        SizedBox(height: size.height * 0.016),
        Text(
          'Highlighted Projects',
          textAlign: TextAlign.center,
          style: AppStyles.heading.copyWith(fontSize: 32),
        ),
        SizedBox(height: size.height * 0.02),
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
}
