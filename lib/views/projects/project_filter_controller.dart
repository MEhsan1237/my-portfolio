import 'package:flutter/foundation.dart';
import '../../models/project_model.dart';
import 'project_constants.dart';
import 'project_url_sync.dart';

/// Manages project category filtering, featured ordering, URL query sync,
/// and "See More" / "Show Less" pagination state.
class ProjectFilterController extends ChangeNotifier {
  final List<ProjectModel> _allProjects;
  ProjectFilter _filter;
  bool _isExpanded = false;

  ProjectFilterController({
    required List<ProjectModel> projects,
    ProjectFilter? initialFilter,
  })  : _allProjects = projects,
        _filter = initialFilter ??
            ProjectFilter.fromQuery(readInitialFilterQuery());

  ProjectFilter get filter => _filter;
  bool get isExpanded => _isExpanded;

  List<ProjectModel> get _filteredProjects {
    final matching = _allProjects
        .where((project) => _filter.matches(project.category))
        .toList(growable: false);

    if (_filter != ProjectFilter.all) return matching;

    // Featured projects appear first in "All" while preserving relative order.
    final featured = <ProjectModel>[];
    final regular = <ProjectModel>[];
    for (final project in matching) {
      if (project.featured) {
        featured.add(project);
      } else {
        regular.add(project);
      }
    }
    return [...featured, ...regular];
  }

  List<ProjectModel> get visible {
    final items = _filteredProjects;
    if (_isExpanded ||
        items.length <= ProjectSectionConstants.initialVisibleCount) {
      return items;
    }
    return items.sublist(0, ProjectSectionConstants.initialVisibleCount);
  }

  int get totalInFilter => _filteredProjects.length;

  bool get hasMore =>
      !_isExpanded &&
      totalInFilter > ProjectSectionConstants.initialVisibleCount;

  bool get canShowLess =>
      _isExpanded &&
      totalInFilter > ProjectSectionConstants.initialVisibleCount;

  int get remainingCount =>
      (totalInFilter - ProjectSectionConstants.initialVisibleCount)
          .clamp(0, totalInFilter);

  int countFor(ProjectFilter categoryFilter) {
    return _allProjects
        .where((project) => categoryFilter.matches(project.category))
        .length;
  }

  void setFilter(ProjectFilter nextFilter) {
    if (_filter == nextFilter && !_isExpanded) return;
    _filter = nextFilter;
    _isExpanded = false; // Reset See More state when switching tabs.
    replaceFilterQueryParam(nextFilter.queryValue);
    notifyListeners();
  }

  void showMore() {
    if (_isExpanded) return;
    _isExpanded = true;
    notifyListeners();
  }

  void showLess() {
    if (!_isExpanded) return;
    _isExpanded = false;
    notifyListeners();
  }
}
