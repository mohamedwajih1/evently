import 'package:material_ui/material_ui.dart';
import 'package:svg_flutter/svg.dart';

import '../common/app_assets.dart';
import '../common/theme/app_colors.dart';

class CustomSwitch extends StatelessWidget {
  const CustomSwitch({super.key, required this.isEng, required this.onChanged});
  final bool isEng;
  final ValueChanged<bool> onChanged;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isEng),
      child: Container(
        height: 30,
        width: 63,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.purpleMainColor, width: 2),
          // color: AppColors.purpleColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: [
            Align(
              alignment: isEng ? Alignment.centerRight : Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.all(0),
                child: SvgPicture.asset(
                  isEng ? AppAssets.aRBIcon : AppAssets.eNGIcon,
                  width: 21,
                ),
              ),
            ),
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: isEng ? Alignment.centerLeft : Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.purpleMainColor,
                ),
                child: SvgPicture.asset(
                  isEng ? AppAssets.eNGIcon : AppAssets.aRBIcon,
                  width: 21,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
