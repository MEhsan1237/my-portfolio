import 'package:flutter/material.dart';
import '../models/project_model.dart';

class ProjectsViewModel {
  final List<ProjectModel> projects = [
    ProjectModel(
      title: "News App",
      image: "assets/images/news.one.png",
      description: "Real-time news aggregator with category filtering and beautiful UI.",
      url: "https://github.com/MEhsan1237/news-app",
      tags: ["Flutter", "Rest API", "NewsAPI"],
    ),
    ProjectModel(
      title: "Blood Donation",
      image: "assets/images/blood.one.png",
      description: "Connecting donors with recipients through real-time notifications.",
      url: "https://github.com/MEhsan1237/Blood_Donation_App",
      tags: ["Flutter", "Firebase", "Maps"],
    ),
    ProjectModel(
      title: "Room Booking App",
      image: "assets/images/room.book.png",
      description: "Seamless room booking experience with elegant design and clean code.",
      url: "https://github.com/MEhsan1237/room-booking-app",
      tags: ["Flutter", "GetX", "Firebase"],
    ),
    ProjectModel(
      title: "Van Tracking App",
      image: "assets/images/van.app.png",
      description: "Reliable van tracking with location updates and clean architecture.",
      url: "https://github.com/MEhsan1237/School-van-app",
      tags: ["Flutter", "Google Maps", "Firebase"],
    ),
    ProjectModel(
      title: "Quiz App",
      image: "assets/images/quiz.one.png",
      description: "Interactive quiz application with real-time scoring and leaderboards.",
      url: "https://github.com/MEhsan1237/Quiz-App-",
      tags: ["Flutter", "Firebase", "Animations"],
    ),
    ProjectModel(
      title: "Status Saver App",
      image: "assets/images/status.app.png",
      description: "Simple UI design for saving, viewing, and managing social media statuses..",
      url: "https://github.com/MEhsan1237/status_saver_app",
      tags: ["Flutter", "UI", "Local Storage"],
    ),
    ProjectModel(
      title: "Covid App",
      image: "assets/images/virus.two.png",
      description: "Real-time COVID-19 tracking application and interactive charts",
      url: "https://github.com/MEhsan1237/covid_app",
      tags: ["Flutter", "Vaccine", "Graphs"],
    ),
    ProjectModel(
      title: "Resume App",
      image: "assets/images/resume.cv.png",
      description: "A resume builder creates professional CVs templates and PDF export.",
      url: "https://github.com/MEhsan1237/Resume-App",
      tags: ["Flutter", "GetX", "PDF"],
    ),
    ProjectModel(
      title: "Mmall",
      image: "assets/images/img.png",
      description:
          "Multi-vendor shopping app with COD checkout and real-time order tracking.",
      url: "https://github.com/MEhsan1237",
      tags: ["Flutter", "E-Commerce", "iOS"],
      imageFit: BoxFit.contain,
    ),
  ];

  // Helper getters for projects in rows (if needed)
  List<ProjectModel> get projectsRow1 => projects.length >= 3 ? projects.sublist(0, 3) : projects;
  List<ProjectModel> get projectsRow2 => projects.length >= 6 ? projects.sublist(3, 6) : (projects.length > 3 ? projects.sublist(3) : []);
  List<ProjectModel> get projectsRow3 => projects.length > 6 ? projects.sublist(6) : [];
}
