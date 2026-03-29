import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_scound_task/Core/Const/App_Color.dart';
import 'package:my_scound_task/feature/auth/view/LoginScreen.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_button.dart';
import 'package:my_scound_task/feature/auth/widgets/onboarding_data.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;
  final int totalPages = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: totalPages,
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return OnboardingData(
                          nameImage: "images/page1image.png",

                          text: "Explore the\nworld easily",
                          textAlignname: "To your desire",
                        );
                      } else if (index == 1) {
                        return OnboardingData(
                          nameImage: "images/page2image.png",
                          text: "Reach the\nunknown spot",
                          textAlignname: "To your destination",
                        );
                      } else {
                        return OnboardingData(
                          nameImage: "images/page3image.png",
                          text: "Make connects\nwith Travello",
                          textAlignname: "To your dream trip",
                        );
                      }
                    },
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(bottom: 50, left: 15),
                child: Row(
                  children: List.generate(totalPages, (index) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 3),
                      height: 11,

                      width: currentPage == index ? 25 : 25,
                      decoration: BoxDecoration(
                        color: currentPage == index
                            ? AppColors.primarycolor
                            : Color(0xffCFF7686),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    );
                  }),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(left: 200, bottom: 20),
                child: GestureDetector(
                  onTap: () {
                    if (currentPage == totalPages - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    } else {
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Image.asset(
                    "images/nextimage.png",
                    width: 60,
                    height: 60,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Gap(60),
            ],
          ),
        ],
      ),
    );
  }
}
