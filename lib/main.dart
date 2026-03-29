import 'package:flutter/material.dart';
import 'package:my_scound_task/feature/auth/view/OnboardingScreen.dart';
import 'package:my_scound_task/feature/auth/view/SplashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Splashscreen());
  }
}
