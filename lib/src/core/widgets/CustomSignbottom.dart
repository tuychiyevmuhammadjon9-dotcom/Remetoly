import 'package:flutter/material.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';

class CustomSignbottom extends StatelessWidget {
  const CustomSignbottom({super.key, required this.text, required this.logo});
  final String text;
  final String logo;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.boxBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(logo, width: 25, height: 25, fit: BoxFit.cover),
            SizedBox(width: 40),
            Customtext(text: text, fontsize: 11, color: AppColors.black),
          ],
        ),
      ),
    );
  }
}
