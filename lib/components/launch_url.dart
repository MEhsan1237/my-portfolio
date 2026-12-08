import 'package:flutter/material.dart';
import 'package:practice_web/components/custom_animations.dart';
import 'package:url_launcher/url_launcher.dart';

class RowLaunchScreen extends StatefulWidget {
  final String url;
  final IconData icon;

  const RowLaunchScreen({super.key, required this.url, required this.icon});

  @override
  State<RowLaunchScreen> createState() => _RowLaunchScreenState();
}

class _RowLaunchScreenState extends State<RowLaunchScreen> {
  Future<void> _launchUrl() async {
    final Uri uri = Uri.parse(widget.url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch ${widget.url}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.hoverDuration;

    return HoverItem(
      builder: (isHovered) => InkWell(
        onTap: _launchUrl,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 25),
          transform: (isHovered && !reduceMotion)
              ? Matrix4.translationValues(0.0, -2.0, 0.0)
              : Matrix4.identity(),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isHovered
                  ? [Colors.deepPurpleAccent.shade100, Colors.deepPurpleAccent]
                  : [Colors.deepPurpleAccent, Colors.deepPurple.shade700],
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurpleAccent.withValues(
                  alpha: isHovered ? 0.42 : 0.25,
                ),
                blurRadius: isHovered ? 12 : 8,
                offset: Offset(0, isHovered ? 6 : 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "View Project",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10),
              Icon(widget.icon, color: Colors.white, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
