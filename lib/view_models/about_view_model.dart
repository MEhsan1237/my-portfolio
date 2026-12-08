class AboutHighlight {
  final String label;
  final String detail;

  const AboutHighlight({required this.label, required this.detail});
}

class AboutViewModel {
  final String headerTag = "ABOUT ME";
  final String headerTitle = "Engineering With Precision";
  final String mainTitle = "Building Fast, Scalable Mobile & Web Products";
  final String description =
      "With 5+ years of hands-on experience, I architect production-ready applications using Flutter and the MERN stack—combining clean architecture, real-time backends, and thoughtful UI/UX to deliver reliable digital experiences.";

  final List<AboutHighlight> highlights = const [
    AboutHighlight(
      label: "Cross-Platform Mobile & Web",
      detail: "Flutter, Dart, React.js & Next.js",
    ),
    AboutHighlight(
      label: "Backend, APIs & Real-Time",
      detail: "Node.js, Express, REST APIs & Socket.io",
    ),
    AboutHighlight(
      label: "Databases & Delivery",
      detail: "Firebase, Supabase, MongoDB, SQL & CI/CD",
    ),
  ];

  final String aboutImage = "assets/images/profile.mine2.png";
  final String experienceYears = "5+";
}
