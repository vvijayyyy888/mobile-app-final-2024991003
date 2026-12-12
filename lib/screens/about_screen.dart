import 'package:flutter/material.dart';

/// About screen with my name, student ID and photo (like the Name Card app).
///
/// TODO: replace the name and student ID below, and put your photo at
/// assets/me.jpg.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const String myName = 'Vijay Kumar Gurung';
  static const String studentId = '2024991003';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 70,
                backgroundImage: const AssetImage('assets/me.jpg'),
                onBackgroundImageError: (error, stackTrace) {},
              ),
              const SizedBox(height: 20),
              Text(myName, style: textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text('Student ID: $studentId', style: textTheme.titleMedium),
              const SizedBox(height: 24),
              const Text(
                'Spoonful — Mobile App Design (Flutter) final project, 2026-2.\n'
                'Recipe data from TheMealDB.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
