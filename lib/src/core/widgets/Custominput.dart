// ignore: file_names
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';

class CustomInputWidget extends StatelessWidget {
  const CustomInputWidget({super.key, required this.hintText, this.controller});
  final String hintText;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: TextFormField(
        controller: controller,
        cursorColor: AppColors.primary,
        cursorWidth: 2,
        cursorErrorColor: Colors.red,
        decoration: InputDecoration(
          hintTextDirection: TextDirection.ltr,
          hintText: hintText,
          hintStyle: GoogleFonts.dmSans(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: AppColors.textGrey,  
          ),
          fillColor: AppColors.boxGrey,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
