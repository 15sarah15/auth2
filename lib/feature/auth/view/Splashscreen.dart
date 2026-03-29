import 'dart:async';
import 'package:flutter/material.dart';
import 'package:my_scound_task/Core/Const/App_Color.dart';
import 'package:my_scound_task/feature/auth/view/OnboardingScreen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarycolor,
      body: Padding(
        padding: const EdgeInsets.only(top: 245, left: 70),
        child: Column(
          children: [
            Image.asset("images/onboardingimage.png", width: 244, height: 216),
          ],
        ),
      ),
    );
  }
}
