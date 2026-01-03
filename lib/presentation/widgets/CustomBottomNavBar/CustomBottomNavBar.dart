import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:directive_sun/constant/app_icons/app_icons.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';
import 'package:directive_sun/presentation/widgets/CustomIconGradient/CustomIconGradient.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppColors appColor = theme.extension<AppColors>()!;
    final items = [AppIcons.home, AppIcons.tv, AppIcons.more];
    final itemsICons = [Icons.home, Icons.tv, Icons.more];
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      // decoration: BoxDecoration(
      //   borderRadius: BorderRadius.only(
      //     topLeft: Radius.circular(0.r),
      //     topRight: Radius.circular(0.r),
      //   ),
      //   gradient: LinearGradient(
      //     colors: [appColor.appPrimaryDarker, appColor.appPrimary20],
      //   ),
      // ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [appColor.appPrimary20, appColor.backgroundColor]
              : [appColor.appPrimary, appColor.appPrimaryDarker],
          // colors: [appColor.appPrimary20, appColor.backgroundColor],
        ),
        // color: appColor.textBlack.withOpacity(0.05),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40.r),
          topRight: Radius.circular(40.r),
        ),
        border: Border.all(
          color: appColor.textBlack.withOpacity(0.1),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(items.length, (index) {
          final isSelected = currentIndex == index;
          final bool isNotMiddleIcon = (index == 1);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
            child: GestureDetector(
              onTap: () => onTap(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(15),
                // decoration: BoxDecoration(
                //   shape: BoxShape.circle,
                //   color: isSelected
                //       ? appColor.appPrimaryLight
                //       : Constants.greyBoxShade,
                // ),
                child: isSelected
                    ? IconGradientShader(
                        gradient: LinearGradient(
                          colors: !isDark
                              ? [
                                  appColor.appPrimaryDarker,

                                  appColor.appPrimaryDarker,
                                ]
                              : [
                                  appColor.appPrimary,
                                  appColor.appPrimarySecondary,
                                ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        child: Image.asset(
                          items[index],
                          height: !isNotMiddleIcon ? 25.h : 28.h,
                          width: !isNotMiddleIcon ? 25.w : 28.w,
                          color: Colors.white,
                        ),
                      )
                    : Image.asset(
                        items[index],
                        color: !isDark
                            ? appColor.appPrimary20
                            : Colors.grey.shade600,
                        height: !isNotMiddleIcon ? 25.h : 28.h,
                        width: !isNotMiddleIcon ? 25.w : 28.w,
                      ),
              ),
            ),
          ).paddingOnly(bottom: 8.0);
        }),
      ),
    );
  }
}
