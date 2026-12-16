import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/app_assets.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_theme.dart';
import '../../common/theme/theme_controller.dart';
import '../../widgets/custom_switch.dart';
import 'onboarding.dart';

class FirstOnboarding extends StatefulWidget {
  const FirstOnboarding({super.key});
  static final String routName = '/FirstOnboarding';

  @override
  State<FirstOnboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<FirstOnboarding> {
  bool isDark = themeNotifier.value == ThemeMode.dark;
  bool isENG = false;
  void saveTheme(bool isDark) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool theme = await prefs.setBool('SaveThemePrefsKey', isDark);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: screenHeight * 0.03,
              left: screenWidth * 0.04,
              right: screenWidth * 0.04,
            ),
            child: Column(
              spacing: 28,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Image.asset(AppAssets.eventlyLogo, width: 159)],
                ),
                Image.asset(
                  AppAssets.lightOnboardingImages[0],
                  width: screenWidth * 0.93,
                ),
                Text(
                  AppAssets.eventlyOnboardingTitles[0],
                  style: TextStyle(
                    color: AppColors.purpleMainColor,
                    fontSize: screenWidth * 0.055,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  AppAssets.eventlyOnboardingSbTitles[0],
                  style: TextStyle(
                    color: isDark
                        ? AppTheme.darkTheme.textTheme.bodyMedium!.color
                        : AppTheme.lightTheme.textTheme.bodyMedium!.color,
                    fontSize: screenWidth * 0.045,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Language',
                          style: TextStyle(
                            color: AppColors.purpleMainColor,
                            fontSize: screenWidth * 0.06,
                          ),
                        ),
                        Spacer(),
                        CustomSwitch(
                          isEng: isENG,
                          onChanged: (value) {
                            isENG = value;
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Theme',
                          style: TextStyle(
                            color: AppColors.purpleMainColor,
                            fontSize: screenWidth * 0.06,
                          ),
                        ),
                        Spacer(),
                        Switch(
                          value: isDark,
                          onChanged: (value) {
                            setState(() {
                              isDark = value;
                              saveTheme(isDark);
                              themeNotifier.value = isDark
                                  ? ThemeMode.dark
                                  : ThemeMode.light;
                              print('==> $isDark');
                            });
                          },
                          thumbIcon: WidgetStateProperty.resolveWith<Icon?>((
                            states,
                          ) {
                            if (states.contains(WidgetState.selected)) {
                              return Icon(
                                Icons.nightlight_round,
                                color: AppColors.purpleMainColor,
                              );
                            }
                            return Icon(Icons.wb_sunny, color: Colors.white);
                          }),
                          activeThumbColor: Colors.white,
                          activeTrackColor: AppColors.purpleMainColor,
                          inactiveThumbColor: AppColors.purpleMainColor,
                          inactiveTrackColor: Colors.white,
                          trackOutlineColor: WidgetStatePropertyAll(
                            AppColors.purpleMainColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(Onboarding.routName);
                  },
                  child: Container(
                    alignment: Alignment(0, 0),
                    decoration: BoxDecoration(
                      color: AppColors.purpleMainColor,
                      borderRadius: BorderRadius.circular(screenWidth * 0.033),
                    ),
                    height: screenHeight * 0.056,
                    child: Text(
                      'Let’s Start',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth * 0.055,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
