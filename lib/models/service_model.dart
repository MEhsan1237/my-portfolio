import 'package:flutter/material.dart';

class ServiceModel {
  final String number;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> tags;

  const ServiceModel({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.tags,
  });
}
