import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_scound_task/feature/auth/view/LoginScreen.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_button.dart';

class ForgetScreen extends StatelessWidget {
  const ForgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(40),

            Padding(
              padding: const EdgeInsets.only(top: 90),
              child: Text(
                "Almost there",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
            ),

            Gap(10),

            RichText(
              text: TextSpan(
                style: TextStyle(color: Colors.black54, fontSize: 15),
                children: [
                  TextSpan(
                    text: "Please enter the 6-digit code sent to your email ",
                  ),
                  TextSpan(
                    text: "contact.uixexperts@gmail.com",
                    style: TextStyle(color: Colors.red),
                  ),
                  TextSpan(text: " for \nverification."),
                ],
              ),
            ),

            Gap(40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: 45,
                  height: 55,

                  child: TextFormField(
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      fillColor: Color.fromARGB(255, 229, 229, 230),
                      filled: true,
                      counterText: '',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                );
              }),
            ),

            Gap(40),

            Center(
              child: CustomButton(text: "Verify", onPressed: () {}),
            ),

            Gap(20),

            Center(
              child: Text(
                "Didn't receive any code? Resend Again",
                style: TextStyle(fontSize: 13),
              ),
            ),

            Gap(5),

            const Center(
              child: Text(
                "Request a new code in 00:30s",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
            Gap(200),
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Loginscreen()),
                );
              },
              child: Image.asset(
                "images/nextimage.png",
                width: 60,
                height: 60,
                fit: BoxFit.contain,
              ),
            ),

            Gap(20),
          ],
        ),
      ),
    );
  }
}
