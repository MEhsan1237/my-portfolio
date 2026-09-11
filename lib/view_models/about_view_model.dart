import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:practice_web/utils/constants.dart';
import '../models/expertise_model.dart';

class AboutViewModel {
  final String headerTag = "ABOUT ME";
  final String headerTitle = "Inspired by Innovation";
  final String mainTitle = "Building Modern Web & Mobile Experiences";
  final String description = "I specialize in building high-end mobile and web applications using Flutter and the MERN stack. My approach combines technical excellence with a deep understanding of user psychology to create digital products that aren't just functional, but delightful to use.";
  final String aboutImage = "assets/images/profile.mine2.png";
  final String experienceYears = "5+";

  final List<ExpertiseModel> expertise = [
    ExpertiseModel(title: "High Performance", icon: FontAwesomeIcons.bolt, color: AppColors.primary),
    ExpertiseModel(title: "Responsive Design", icon: FontAwesomeIcons.expand, color: AppColors.accent),
    ExpertiseModel(title: "Clean Architecture", icon: FontAwesomeIcons.code, color: AppColors.secondary),
    ExpertiseModel(title: "Modern Technology", icon: FontAwesomeIcons.microchip, color: Colors.orangeAccent),
  ];
}
