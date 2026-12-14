import 'package:flutter/material.dart';

import '../common/app_consts.dart';
import '../common/theme/app_colors.dart';
import '../common/theme/theme_controller.dart';

class Login extends StatelessWidget {
  Login({super.key});
  static final String routName = '/Login';
  final bool isDark = themeNotifier.value == ThemeMode.dark;
  @override
  Widget build(BuildContext context) {
    print('3===>$isDark');
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkPurpleColor : Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppConsts.loginAppLogo, width: 136, height: 186),
            ],
          ),
        ),
      ),
    );
  }
}
