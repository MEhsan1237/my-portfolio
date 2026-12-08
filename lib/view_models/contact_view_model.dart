import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../firebase_options.dart';
import '../models/social_model.dart';


class ContactViewModel {
  final String headerTag = "CONTACT ME";
  final String headerTitle = "Let's Build Something Great";
  
  final String contactDescription = "I'm currently available for freelance work and full-time opportunities. Feel free to reach out!";
  final String email = "mehsan4270@gmail.com";
  final String phone = "+92 303 9095463";
  final String location = "Lahore, Punjab, Pakistan";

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

  final String footerDescription = "A passionate developer focused on building high-end, production-ready applications with Flutter and the MERN stack. Turning complex problems into elegant digital solutions.";

  // MVVM Logic
  String? validateForm({required String name, required String email, required String message}) {
    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      return "Please fill all fields";
    }
    if (!email.contains('@') || !email.contains('.')) {
      return "Please enter a valid email address";
    }
    return null; // Valid
  }

  Future<void> makePhoneCall() async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phone.replaceAll(' ', ''),
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<void> sendEmail() async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Portfolio Inquiry', // Optional: adds a default subject
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<bool> submitMessage({
    required String name,
    required String email,
    required String message,
  }) async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
      await FirebaseFirestore.instance.collection('messages').add({
        'name': name.trim(),
        'email': email.trim(),
        'message': message.trim(),
        'timestamp': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      debugPrint("Error sending message: $e");
      return false;
    }
  }
}

