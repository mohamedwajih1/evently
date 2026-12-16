import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../common/app_assets.dart';
import '../../common/app_consts.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_theme.dart';
import '../../common/theme/theme_controller.dart';
import '../../widgets/onbording_indecator.dart';
import '../app_account/login.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});
  static final String routName = '/onboarding';

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final bool isDark = themeNotifier.value == ThemeMode.dark;

  int currentPage = 0;
  final PageController _controller = PageController();

  void nextPage() {
    _controller.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  void previousPage() {
    _controller.previousPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  void prfsFinshOnboarding() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(AppConsts.onboardingFinshedKey, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark
          ? AppTheme.darkTheme.scaffoldBackgroundColor
          : AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 28,
              children: [
                Image.asset(AppAssets.eventlyLogo, width: 159),
                Expanded(
                  child: PageView.builder(
                    onPageChanged: (value) {
                      setState(() {
                        currentPage = value;
                      });
                    },
                    controller: _controller,
                    itemCount: AppAssets.lightOnboardingImages.length - 1,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 28,
                        children: [
                          Center(
                            child: Image.asset(
                              isDark
                                  ? AppAssets.darkOnboardingImages[index + 1]
                                  : AppAssets.lightOnboardingImages[index + 1],
                              width: 357,
                              height: 357,
                            ),
                          ),
                          Text(
                            'Find Events That Inspire You',
                            style: TextStyle(
                              color: AppColors.purpleMainColor,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            AppAssets.eventlyOnboardingSbTitles[index + 1],
                            style: TextStyle(
                              color: isDark
                                  ? AppTheme
                                        .darkTheme
                                        .textTheme
                                        .bodyMedium!
                                        .color
                                  : AppTheme
                                        .lightTheme
                                        .textTheme
                                        .bodyMedium!
                                        .color,
                              fontSize: 18,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                SizedBox(
                  height: 45,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Visibility(
                        maintainSize: true,
                        maintainAnimation: true,
                        maintainState: true,
                        visible: currentPage != 0,
                        child: InkWell(
                          onTap: () {
                            previousPage();
                          },
                          child: SvgPicture.asset(
                            AppAssets.arrowBack,
                            width: 45,
                            height: 45,
                          ),
                        ),
                      ),
                      Spacer(),
                      Row(
                        spacing: 6,
                        children: List.generate(
                          AppAssets.darkOnboardingImages.length - 1,
                          (index) {
                            return OnbordingIndecator(
                              isCuurent: currentPage == index,
                            );
                          },
                        ),
                      ),

                      Spacer(),

                      InkWell(
                        onTap: () {
                          print('1===> $currentPage');
                          if (currentPage ==
                              AppAssets.darkOnboardingImages.length - 2) {
                            prfsFinshOnboarding();
                            //ToDo github syncronization
                            Navigator.of(
                              context,
                            ).pushReplacementNamed(Login.routName);
                          } else {
                            setState(() {
                              nextPage();
                            });
                          }
                        },
                        child: SvgPicture.asset(
                          AppAssets.nextArrow,
                          width: 45,
                          height: 45,
                        ),
                      ),
                    ],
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
