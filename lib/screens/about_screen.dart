import 'package:flutter/material.dart';

/// About/Profile screen. Owner: Member 4.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder for Milestone 1. Member 4 adds: app icon, name, version,
    // description, course + section, team list (see the proposal sketch).
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(child: Text('CGPA Planner')),
    );
  }
}
