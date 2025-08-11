import 'package:flutter/material.dart';
import 'screens/camera_screen.dart';
import 'screens/review_screen.dart';
import 'screens/about_screen.dart';

void main() {
  runApp(const AtmApp());
}

class AtmApp extends StatelessWidget {
  const AtmApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ATM Fascia Capture',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (_) => const CameraScreen(),
        '/review': (ctx) => const SizedBox.shrink(),
        '/about': (_) => const AboutScreen(),
      },
    );
  }
}
