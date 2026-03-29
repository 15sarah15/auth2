import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_scound_task/Core/Const/App_Color.dart';
import 'package:my_scound_task/Core/utlis/validator.dart';
import 'package:my_scound_task/feature/auth/view/ForgetScreen.dart';
import 'package:my_scound_task/feature/auth/view/RegisterScreen.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_button.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_text.dart';
import 'package:my_scound_task/feature/auth/widgets/custom_user_txt_field.dart';
import 'package:my_scound_task/feature/home/view/HomeScreen.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 130, left: 50),
              child: CustomText(
                text: "Welcome Back",
                fontSize: 40,
                fontFamily: 'Mulish',
                fontWeight: FontWeight.w800,
              ),
            ),
            Center(
              child: CustomText(
                text: "sign in to access your account",
                fontSize: 15,
                fontFamily: 'Mulish',
                fontWeight: FontWeight.w400,
              ),
            ),

            Gap(90),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomUserTxtField(
                    controller: emailcontroller,
                    keyboardType: TextInputType.emailAddress,
                    autofocus: true,
                    hintText: "Enter your email",
                    validator: MyValidators.emailValidator,
                    suffixIcon: Icon(Icons.email_outlined),
                  ),
                  Gap(20),

                  CustomUserTxtField(
                    controller: passwordcontroller,
                    keyboardType: TextInputType.visiblePassword,
                    hintText: "Enter your password",
                    validator: MyValidators.passwordValidator,
                    autofocus: false,
                    suffixIcon: Icon(Icons.remove_red_eye_outlined),
                  ),
                ],
              ),
            ),

            Gap(18),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Positioned(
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
                Text("Remember me"),
                Gap(88),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => ForgetScreen()),
                    );
                  },
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: AppColors.primarycolor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Luckiest_Guy",
                    ),
                  ),
                ),
              ],
            ),

            Gap(200),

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
                text: "New member ? ",
                clickableText: "Register now",
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Registerscreen()),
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
    );
  }
}
