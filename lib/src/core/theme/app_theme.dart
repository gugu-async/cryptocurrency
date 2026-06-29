import 'package:cryptocurrency/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  //LIGHT
  static ThemeData light = ThemeData(
    primaryColor: AppColors.lightPrimaryColor,
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.black,
      displayColor: AppColors.black,
    ),
    scaffoldBackgroundColor: AppColors.lightScaffoldColor,
    cardColor: AppColors.lightCardColor,
    canvasColor: AppColors.lightCanvasColor,
    iconTheme: IconThemeData(color: AppColors.lightIconColor),
  );

  //DARK
  static ThemeData dark = ThemeData(
    primaryColor: AppColors.darkPrimaryColor,

    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.white,
      displayColor: AppColors.white,
    ),
    scaffoldBackgroundColor: AppColors.darkScaffoldColor,
    cardColor: AppColors.darkCardColor,
    canvasColor: AppColors.darkCanvasColor,
    iconTheme: IconThemeData(color: AppColors.darkIconColor),
  );
}
