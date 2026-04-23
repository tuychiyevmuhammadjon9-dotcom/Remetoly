import 'package:flutter/material.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/const/images/Appimages.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';

class CustomHi extends StatelessWidget {
  const CustomHi({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Customtext(
          text: 'HI MUHAMMADJON',
          fontsize: 12,
          color: AppColors.textGrey,
        ),
        SizedBox(width: 7),
        Image.asset(Appimages.hi, width: 20, height: 20, fit: BoxFit.cover),
      ],
    );
  }
}
