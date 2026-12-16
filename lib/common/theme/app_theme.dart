import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = _getAppTheme(
    AppColors.darkTxColor,
    AppColors.lightBgColor,
    AppColors.purpleMainColor,
    AppColors.iconColor,
    AppColors.iconColor,
    AppColors.iconColor,
    AppColors.lightBgColor,
  );
  static final ThemeData darkTheme = _getAppTheme(
    AppColors.lightTxColor,
    AppColors.darkBgColor,
    AppColors.purpleMainColor,
    AppColors.iconColor,
    AppColors.iconColor,
    AppColors.iconColor,
    AppColors.darkBgColor,
  );

  static ThemeData _getAppTheme(
    Color bodyMediumTextThemeColor,
    Color scaffoldBackgroundColor,
    Color bottomNavigationBarBackgroundColor,
    Color bottomNavigationBarSelectedItemColor,
    Color bottomNavigationBarSelectedIconColor,
    Color appBarIconcolor,
    Color appBarbackgroundColor,
    // Color appIconColor,
  ) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.purpleMainColor),
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: bodyMediumTextThemeColor),
      ),
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: bottomNavigationBarBackgroundColor,
        selectedItemColor: bottomNavigationBarSelectedItemColor,
        selectedIconTheme: IconThemeData(
          color: bottomNavigationBarSelectedIconColor,
          size: 24,
          applyTextScaling: true,
        ),
      ),
      appBarTheme: AppBarThemeData(
        actionsIconTheme: IconThemeData(
          color: appBarIconcolor,
          size: 24,
          applyTextScaling: true,
        ),
        backgroundColor: appBarbackgroundColor,
        centerTitle: false,
        iconTheme: IconThemeData(
          color: appBarIconcolor,
          size: 24,
          applyTextScaling: true,
        ),
      ),
    );
  }
}
