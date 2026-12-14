import 'package:flutter/material.dart';

import '../common/theme/app_colors.dart';
import '../common/theme/theme_controller.dart';

class OnbordingIndecator extends StatelessWidget {
  OnbordingIndecator({super.key, required this.isCuurent});
  final bool isCuurent;
  final bool isDarck = themeNotifier.value == ThemeMode.dark;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: isCuurent ? 25 : 9,
      height: 9,
      decoration: BoxDecoration(
        color: isCuurent
            ? AppColors.purpleColor
            : isDarck
            ? Colors.white
            : AppColors.blackColor,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
