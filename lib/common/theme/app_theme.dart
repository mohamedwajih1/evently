import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    textTheme: TextTheme(bodyMedium: TextStyle(color: AppColors.blackColor ) ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.purpleColor,
      selectedItemColor: Colors.white,
      selectedIconTheme: IconThemeData(
        color: Colors.white,
        size: 24,
        applyTextScaling: true,
      ),
    ),
    appBarTheme: AppBarThemeData(
      actionsIconTheme: IconThemeData(
        color: Colors.white,
        size: 24,
        applyTextScaling: true,
      ),
      backgroundColor: AppColors.purpleColor,
      centerTitle: false,
      iconTheme: IconThemeData(
        color: Colors.white,
        size: 24,
        applyTextScaling: true,
      ),
    ),

    scaffoldBackgroundColor: Colors.white,
  );
  static final ThemeData darkTheme = ThemeData(
    textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
    scaffoldBackgroundColor: AppColors.darkPurpleColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.purpleColor,
      selectedItemColor: Colors.white,
      selectedIconTheme: IconThemeData(
        color: Colors.white,
        size: 24,
        applyTextScaling: true,
      ),
    ),
    appBarTheme: AppBarThemeData(
      actionsIconTheme: IconThemeData(
        color: Colors.white,
        size: 24,
        applyTextScaling: true,
      ),
      backgroundColor: AppColors.purpleColor,
      centerTitle: false,
      iconTheme: IconThemeData(
        color: Colors.white,
        size: 24,
        applyTextScaling: true,
      ),
    ),
  );
}
