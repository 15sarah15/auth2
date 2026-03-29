import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_scound_task/Core/utlis/validator.dart';
import 'package:my_scound_task/feature/auth/view/LoginScreen.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_button.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_text.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_user_txt_field.dart';

class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController numbercontroller = TextEditingController();
  final TextEditingController namecontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 130, left: 90),
                  child: CustomText(
                    text: "Get Started",
                    fontSize: 40,
                    fontFamily: 'Mulish',
                    fontWeight: FontWeight.w800,
                  ),
                ),

                Center(
                  child: CustomText(
                    text: "by creating a free account.",
                    fontSize: 15,
                    fontFamily: 'Mulish',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Gap(30),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomUserTxtField(
                        controller: namecontroller,
                        keyboardType: TextInputType.name,
                        hintText: "full name",
                        autofocus: false,
                        validator: MyValidators.displayNameValidator,

                        suffixIcon: Icon(Icons.person_2_outlined),
                      ),
                      Gap(20),

                      CustomUserTxtField(
                        controller: emailcontroller,
                        keyboardType: TextInputType.emailAddress,
                        hintText: "Enter your email",
                        autofocus: true,
                        validator: MyValidators.emailValidator,
                        suffixIcon: Icon(Icons.email_outlined),
                      ),
                      Gap(20),

                      CustomUserTxtField(
                        controller: numbercontroller,
                        keyboardType: TextInputType.number,
                        hintText: "Enter your number",
                        autofocus: true,
                        validator: MyValidators.phoneValidator,
                        suffixIcon: Icon(Icons.phone_android_rounded),
                      ),
                      Gap(20),

                      CustomUserTxtField(
                        controller: passwordcontroller,
                        keyboardType: TextInputType.visiblePassword,
                        hintText: "Enter your password",
                        autofocus: false,
                        validator: MyValidators.passwordValidator,
                        suffixIcon: Icon(Icons.remove_red_eye_outlined),
                      ),
                      Gap(20),
                    ],
                  ),
                ),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Positioned(
                      top: 200,
                      left: 20,
                      child: Checkbox(
                        value: _isChecked,
                        activeColor: Colors.green,
                        checkColor: Colors.white,
                        onChanged: (value) {
                          setState(() {
                            _isChecked = value!;
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(color: Colors.black54, fontSize: 14),
                          children: [
                            TextSpan(
                              text: "By checking the box you agree to our  ",
                            ),
                            TextSpan(
                              text: "Terms",
                              style: TextStyle(color: Colors.red),
                            ),
                            TextSpan(text: "Conditions"),
                            TextSpan(
                              text: "Terms",
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(90),

                Center(
                  child: CustomButton(
                    text: "Next  >",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {}
                    },
                  ),
                ),

                Gap(20),

                Center(
                  child: CustomText(
                    text: "Already a member? ",
                    clickableText: "Login in",
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Loginscreen()),
                    ),
                    fontSizeclickableText: 16,
                    fontSize: 15,
                    fontFamily: " ",
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
