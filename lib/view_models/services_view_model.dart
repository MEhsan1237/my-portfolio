import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:practice_web/utils/constants.dart';
import '../models/service_model.dart';

class ServicesViewModel {
  final String headerTag = "SERVICES";
  final String headerTitle = "What I Deliver";
  final String headerSubtitle =
      "End-to-end engineering from responsive interfaces to scalable backends and real-time systems.";

  final List<ServiceModel> services = const [
    ServiceModel(
      number: "01",
      title: "Full Stack Development",
      description:
          "End-to-end web platforms built with React, Next.js, Node.js, and modular architecture.",
      icon: FontAwesomeIcons.layerGroup,
      color: AppColors.primary,
      tags: ["React / Next.js", "Node.js", "MERN"],
    ),
    ServiceModel(
      number: "02",
      title: "Mobile App Development",
      description:
          "Native-quality Android and iOS apps engineered with Flutter, Dart, and smooth 60fps UI.",
      icon: FontAwesomeIcons.mobileScreen,
      color: AppColors.secondary,
      tags: ["Flutter", "Dart", "Cross-Platform"],
    ),
    ServiceModel(
      number: "03",
      title: "REST API Engineering",
      description:
          "Secure, versioned, and well-structured APIs designed for reliable performance at scale.",
      icon: FontAwesomeIcons.server,
      color: AppColors.accent,
      tags: ["Express", "Auth & Security", "REST"],
    ),
    ServiceModel(
      number: "04",
      title: "Database Architecture",
      description:
          "Efficient schemas, query optimization, and real-time sync across SQL and NoSQL systems.",
      icon: FontAwesomeIcons.database,
      color: Colors.orangeAccent,
      tags: ["Firebase", "MongoDB", "SQL"],
    ),
    ServiceModel(
      number: "05",
      title: "Real-Time & WebSockets",
      description:
          "Low-latency live chat, location tracking, and instant updates powered by Socket.io.",
      icon: FontAwesomeIcons.bolt,
      color: Colors.greenAccent,
      tags: ["Socket.io", "Live Sync", "Events"],
    ),
    ServiceModel(
      number: "06",
      title: "UI/UX & Design Systems",
      description:
          "Responsive, accessible interfaces translated cleanly from Figma into reusable components.",
      icon: FontAwesomeIcons.penNib,
      color: Colors.pinkAccent,
      tags: ["Figma", "Design Systems", "UX"],
    ),
  ];
}
