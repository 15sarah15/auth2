import 'package:flutter/material.dart';
import 'package:my_scound_task/Core/Const/App_Color.dart';

class CustomUserTxtField extends StatelessWidget {
  const CustomUserTxtField({
    super.key,
    required this.controller,
    required this.keyboardType,
    required this.hintText,
    required this.autofocus,
    this.validator,
    required this.suffixIcon,
  });
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String hintText;
  final bool autofocus;
  final String? Function(String?)? validator;
  final Widget suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 20, left: 20),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        autofocus: autofocus,

        decoration: InputDecoration(
          // sufffixIcon: Icon(Icons.access_time),
          suffixIcon: suffixIcon,
          hintText: hintText,
          hintStyle: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
          fillColor: Colors.grey[200],
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
