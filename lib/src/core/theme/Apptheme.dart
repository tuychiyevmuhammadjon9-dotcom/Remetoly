import 'package:flutter/material.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),

    textTheme: ThemeData.light().textTheme.apply(
      decoration: TextDecoration.none,
    ),  

    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    textTheme: ThemeData.dark().textTheme.apply(
      decoration: TextDecoration.none,
    ),
  );
}
