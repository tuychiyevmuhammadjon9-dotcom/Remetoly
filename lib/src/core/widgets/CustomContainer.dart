import 'package:flutter/material.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key, required this.text, this.color});
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Customtext(
          text: text,
          fontsize: 12,
          color: color ?? AppColors.black,
        ),
      ),
    );
  }
}
