import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeViewModel {
  final String greeting = "WELCOME TO MY PORTFOLIO";
  final String name = "Muhammad Ehsan";
  final List<String> titles = [
    "Flutter Developer.",
    "Front End Web Developer.",
    "MERN Stack Developer.",
    "Desktop Developer.",
    "UI/UX Enthusiast.",
  ];
  final String description = "Architecting and developing scalable, production-ready mobile and web applications with modern technologies, clean architecture, and strong focus on performance.";
  final String profileImage = "assets/images/me_dp.one.png";
  
  // Relative path to the file in your 'web' folder
  final String cvUrl = "cv.pdf"; 

  Future<void> downloadCV() async {
    try {
      final Uri url = Uri.parse(cvUrl);
      // Directly launching without canLaunchUrl check because it often fails for local assets on web
      await launchUrl(
        url, 
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      debugPrint("Error downloading CV: $e");
    }
  }
}

