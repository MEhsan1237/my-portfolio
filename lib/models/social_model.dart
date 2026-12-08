import 'package:flutter/material.dart';

class SocialModel {
  final IconData icon;
  final String url;
  final Color color;
  final String? label;

  const SocialModel({
    required this.icon,
    required this.url,
    required this.color,
    this.label,
  });
}
