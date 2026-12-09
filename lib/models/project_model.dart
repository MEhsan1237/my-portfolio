import 'package:flutter/material.dart';

enum ProjectCategory { app, website, saas }

enum ProjectFilter {
  all('All', 'all'),
  app('Apps', 'apps'),
  website('Websites', 'websites'),
  saas('SaaS', 'saas');

  final String label;
  final String queryValue;

  const ProjectFilter(this.label, this.queryValue);

  static ProjectFilter fromQuery(String? value) {
    if (value == null) return ProjectFilter.all;
    final normalized = value.trim().toLowerCase();
    for (final filter in ProjectFilter.values) {
      if (filter.queryValue == normalized) return filter;
    }
    return ProjectFilter.all;
  }

  bool matches(ProjectCategory category) {
    return switch (this) {
      ProjectFilter.all => true,
      ProjectFilter.app => category == ProjectCategory.app,
      ProjectFilter.website => category == ProjectCategory.website,
      ProjectFilter.saas => category == ProjectCategory.saas,
    };
  }
}

class ProjectModel {
  final String id;
  final String title;
  final ProjectCategory category;
  final String description;
  final String image;
  final List<String> tags;
  final String? liveUrl;
  final String? repoUrl;
  final bool featured;
  final Alignment imageAlignment;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.image,
    required this.tags,
    this.liveUrl,
    this.repoUrl,
    this.featured = false,
    this.imageAlignment = Alignment.center,
  });
}
