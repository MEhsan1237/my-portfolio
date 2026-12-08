import 'package:flutter/material.dart';

class SkillModel {
  final String title;
  final double level;
  final IconData icon;
  final Color color;
  final String? category;

  const SkillModel({
    required this.title,
    required this.level,
    required this.icon,
    required this.color,
    this.category,
  });
}
