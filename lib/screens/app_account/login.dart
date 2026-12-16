import 'package:material_ui/material_ui.dart';

import '../../common/app_assets.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/theme_controller.dart';

class Login extends StatelessWidget {
  Login({super.key});
  static final String routName = '/Login';
  final bool isDark = themeNotifier.value == ThemeMode.dark;
  @override
  Widget build(BuildContext context) {
    print('3===>$isDark');
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBgColor : Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppAssets.loginAppLogo, width: 136, height: 186),
            ],
          ),
        ),
      ),
    );
  }
}
