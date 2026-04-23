import 'dart:core';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';

class Customtext extends StatelessWidget {
  const Customtext({
    super.key,
    required this.text,
    required this.fontsize,
    this.color,
    this.textalign,
  });
  final String text;
  final double fontsize;
  final Color? color;
  final dynamic textalign;

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textalign,
      text,
      style: GoogleFonts.dmSans(
        fontSize: fontsize,
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.white,
      ),
    );
  }
}
