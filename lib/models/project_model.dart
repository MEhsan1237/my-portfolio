import 'package:flutter/material.dart';

class ProjectModel {
  final String title;
  final String image;
  final String description;
  final String url;
  final List<String> tags;
  final BoxFit imageFit;

  const ProjectModel({
    required this.title,
    required this.image,
    required this.description,
    required this.url,
    required this.tags,
    this.imageFit = BoxFit.cover,
  });
}
