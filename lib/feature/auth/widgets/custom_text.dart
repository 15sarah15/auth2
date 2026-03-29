import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:my_scound_task/Core/Const/App_Color.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.textAlign,
    required this.fontSize,
    this.clickableText,
    this.onTap,
    required this.fontFamily,
    required this.fontWeight,
    this.fontSizeclickableText,
  });

  final String text;
  final String? clickableText;
  final VoidCallback? onTap;
  final TextAlign? textAlign;
  final double fontSize;
  final String fontFamily;
  final FontWeight fontWeight;
  final double? fontSizeclickableText;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign ?? TextAlign.start,
      text: TextSpan(
        style: TextStyle(
          fontFamily: fontFamily,
          fontWeight: fontWeight,

          fontSize: fontSize,
          letterSpacing: 0.2,
          color: AppColors.textheadingcolor,
        ),
        children: [
          TextSpan(text: text),
          if (clickableText != null)
            TextSpan(
              text: clickableText,
              style: TextStyle(
                color: AppColors.primarycolor,
                fontSize: fontSizeclickableText,
                fontFamily: "Luckiest_Guy",
              ),
              recognizer: TapGestureRecognizer()..onTap = onTap,
            ),
        ],
      ),
    );
  }
}
