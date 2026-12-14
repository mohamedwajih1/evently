import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_account/login.dart';
import 'common/app_consts.dart';
import 'common/theme/app_theme.dart';
import 'common/theme/theme_controller.dart';
import 'onboarding/first_onboarding.dart';
import 'onboarding/onboarding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool finshed = await isFinshedOnboarding();
  bool isDark = await isdark();
  themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
  runApp(MyApp(finshed: finshed));
}

Future<bool> isFinshedOnboarding() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return  prefs.getBool(AppConsts.onboardingFinshedKey) ??  false;
}

Future<bool> isdark() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getBool(AppConsts.saveThemePrefsKey) ?? false;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.finshed});
  final bool finshed;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeNotifier,
      builder: (context, value, child) {
        return MaterialApp(
          themeMode: value,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          debugShowCheckedModeBanner: false,
          initialRoute: finshed ? Login.routName : FirstOnboarding.routName,
          routes: {
            FirstOnboarding.routName: (_) => FirstOnboarding(),
            Onboarding.routName: (_) => Onboarding(),
            Login.routName: (_) => Login(),
          },
        );
      },
    );
  }
}
