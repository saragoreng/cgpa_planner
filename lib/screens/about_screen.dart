import 'package:flutter/material.dart';

/// About/Profile screen. Owner: Afiqah Najla
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.school_outlined,
                    size: 64,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'CGPA Planner',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Group HariMeow',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'About the app',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'CGPA Planner helps students organize courses by semester '
              'and calculate semester GPA using credit hours and grades. '
              'Students can explore how changes to their planned grades '
              'affect their GPA and save their course records on the device.',
            ),
            const SizedBox(height: 24),
            Text(
              'Course',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ) ,
            const SizedBox(height: 8),
            const Text(
              'CSCI 4311 Mobile Application Development\n'
              'Section 01\n'
              'International Islamic University Malaysia',
            ),
            const SizedBox(height: 24),
            Text(
              'Our team',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    title: Text('Sara Iman binti Azhar'),
                    subtitle: Text('2311252'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    title: Text('Sara Khadeja binti M Fazli'),
                    subtitle: Text('2318982'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    title: Text('Alya Balqis binti Che Rahim'),
                    subtitle: Text('2313684'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    title: Text('Afiqah Najla binti Mohd Zahori'),
                    subtitle: Text('2318072'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
