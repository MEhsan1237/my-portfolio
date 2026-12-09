import 'package:flutter/material.dart';
import '../models/project_model.dart';

/// Single source of truth for portfolio projects.
/// Adding a new project only requires adding an entry to [projects].
class ProjectsViewModel {
  const ProjectsViewModel();

  final List<ProjectModel> projects = const [
    ProjectModel(
      id: 'mmall',
      title: 'Mmall',
      category: ProjectCategory.app,
      image: 'assets/images/img.png',
      description:
          'Multi-vendor shopping app with COD checkout and real-time order tracking.',
      repoUrl: 'https://github.com/MEhsan1237',
      tags: ['Flutter', 'E-Commerce', 'iOS', 'REST API'],
      featured: true,
      imageAlignment: Alignment.topCenter,
    ),
    ProjectModel(
      id: 'khaopiyo-partner',
      title: 'KhaoPiyo Restaurant Partner',
      category: ProjectCategory.app,
      image: 'assets/images/img_1.png',
      description:
          'Manage restaurant menus, custom delivery radius, and real-time orders.',
      repoUrl: 'https://github.com/MEhsan1237',
      tags: ['Flutter', 'Maps', 'Real-Time', 'Firebase'],
      featured: true,
      imageAlignment: Alignment.topCenter,
    ),
    ProjectModel(
      id: 'news-app',
      title: 'News App',
      category: ProjectCategory.app,
      image: 'assets/images/news.one.png',
      description:
          'Real-time news aggregator with category filtering and clean UI.',
      repoUrl: 'https://github.com/MEhsan1237/news-app',
      tags: ['Flutter', 'REST API', 'NewsAPI'],
      featured: true,
    ),
    ProjectModel(
      id: 'blood-donation',
      title: 'Blood Donation',
      category: ProjectCategory.app,
      image: 'assets/images/blood.one.png',
      description:
          'Connecting donors with recipients through real-time notifications.',
      repoUrl: 'https://github.com/MEhsan1237/Blood_Donation_App',
      tags: ['Flutter', 'Firebase', 'Maps'],
      featured: true,
    ),
    ProjectModel(
      id: 'room-booking',
      title: 'Room Booking App',
      category: ProjectCategory.app,
      image: 'assets/images/room.book.png',
      description:
          'Seamless room booking experience with clean architecture and GetX.',
      repoUrl: 'https://github.com/MEhsan1237/room-booking-app',
      tags: ['Flutter', 'GetX', 'Firebase'],
      featured: true,
    ),
    ProjectModel(
      id: 'van-tracking',
      title: 'Van Tracking App',
      category: ProjectCategory.app,
      image: 'assets/images/van.app.png',
      description:
          'Reliable school van tracking with live location updates and maps.',
      repoUrl: 'https://github.com/MEhsan1237/School-van-app',
      tags: ['Flutter', 'Google Maps', 'Firebase'],
      featured: true,
    ),
    ProjectModel(
      id: 'quiz-app',
      title: 'Quiz App',
      category: ProjectCategory.app,
      image: 'assets/images/quiz.one.png',
      description:
          'Interactive quiz application with real-time scoring and leaderboards.',
      repoUrl: 'https://github.com/MEhsan1237/Quiz-App-',
      tags: ['Flutter', 'Firebase', 'Animations'],
    ),
    ProjectModel(
      id: 'status-saver',
      title: 'Status Saver App',
      category: ProjectCategory.app,
      image: 'assets/images/status.app.png',
      description:
          'Clean utility app for saving, previewing, and managing media statuses.',
      repoUrl: 'https://github.com/MEhsan1237/status_saver_app',
      tags: ['Flutter', 'UI', 'Local Storage'],
    ),
    ProjectModel(
      id: 'covid-app',
      title: 'Covid App',
      category: ProjectCategory.app,
      image: 'assets/images/virus.two.png',
      description:
          'Real-time COVID-19 tracking dashboard with interactive stats charts.',
      repoUrl: 'https://github.com/MEhsan1237/covid_app',
      tags: ['Flutter', 'REST API', 'Charts'],
    ),
    ProjectModel(
      id: 'resume-app',
      title: 'Resume App',
      category: ProjectCategory.app,
      image: 'assets/images/resume.cv.png',
      description:
          'Resume builder creating professional CV templates with PDF export.',
      repoUrl: 'https://github.com/MEhsan1237/Resume-App',
      tags: ['Flutter', 'GetX', 'PDF'],
    ),
  ];
}
