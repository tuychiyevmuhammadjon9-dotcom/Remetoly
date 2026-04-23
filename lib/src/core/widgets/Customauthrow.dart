import 'package:flutter/material.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';

class Customauthrow extends StatelessWidget {
  const Customauthrow({super.key, required this.text, required this.text2});
  final String text;
  final String text2;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Customtext(text: text, fontsize: 12, color: AppColors.textGrey),
        Spacer(),
        Customtext(text: text2, fontsize: 12, color: AppColors.textSecondary),
      ],
    );
  }
}
