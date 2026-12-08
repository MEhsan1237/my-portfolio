import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/social_model.dart';

class HomeViewModel {
  final String greeting = "AVAILABLE FOR OPPORTUNITIES";
  final String name = "Muhammad Ehsan";
  final List<String> titles = const [
    "Flutter & Dart Developer.",
    "Full Stack MERN Engineer.",
    "Frontend Web Architect.",
    "Cross-Platform App Builder.",
    "UI/UX Focused Engineer.",
  ];
  final String description =
      "Engineering scalable, production-grade mobile and web applications with Flutter and the MERN stack—focused on clean architecture, smooth motion, and high-performance user experiences.";
  final List<String> highlights = const [
    "Flutter & Dart",
    "MERN Stack",
    "Firebase & REST APIs",
  ];
  final String profileImage = "assets/images/main.pic.png";

  final List<SocialModel> socials = const [
    SocialModel(
      icon: FontAwesomeIcons.github,
      url: "https://github.com/MEhsan1237",
      color: Color(0xFF181717),
      label: "GitHub",
    ),
    SocialModel(
      icon: FontAwesomeIcons.linkedinIn,
      url: "https://www.linkedin.com/in/muhammad-ehsan-41680731b",
      color: Color(0xFF0077B5),
      label: "LinkedIn",
    ),
    SocialModel(
      icon: FontAwesomeIcons.tiktok,
      url: "https://www.tiktok.com/@mehsan1237",
      color: Color(0xFFFE2C55),
      label: "TikTok",
    ),
  ];

  // Relative path to the file in your 'web' folder
  final String cvUrl = "cv.pdf";

  Future<void> downloadCV() async {
    try {
      // Dynamic URL detection: works on both Localhost and GitHub Pages
      final String baseUrl = Uri.base.origin + Uri.base.path;
      final String fullCvUrl =
          baseUrl.endsWith('/') ? '${baseUrl}cv.pdf' : '$baseUrl/cv.pdf';

      final Uri url = Uri.parse(fullCvUrl);

      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      debugPrint("Error downloading CV: $e");
    }
  }
}
