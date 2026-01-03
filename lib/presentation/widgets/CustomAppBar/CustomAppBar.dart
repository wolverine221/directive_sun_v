import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';
import 'package:directive_sun/presentation/widgets/GradientText/GradientText.dart';

class CustomAppBar extends AppBar {
  CustomAppBar({
    super.key,
    required String titleText,
    bool showBackButton = true,
    bool showAction = false,
    Widget? actionWidget,
    required Color backgroundColor,
    required Color iconColor,
    Gradient? gradient,
  }) : super(
         backgroundColor: backgroundColor,
         elevation: 0,
         shadowColor: Colors.transparent,
         surfaceTintColor: Colors.transparent,
         automaticallyImplyLeading: showBackButton,
         iconTheme: IconThemeData(color: iconColor),
         title: GradientText(
           text: titleText,
           style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400),
         ),
         actions: showAction && actionWidget != null ? [actionWidget] : null,
         centerTitle: true,
       );

  factory CustomAppBar.withDefaultBg({
    required BuildContext context,
    required String titleText,
    bool showBackButton = true,
    bool showAction = false,
    Widget? actionWidget,
    Color? iconColor,
    Gradient? gradient,
  }) {
    final appColor = Theme.of(context).extension<AppColors>()!;
    return CustomAppBar(
      titleText: titleText,
      backgroundColor: appColor.bgGray,
      iconColor: iconColor ?? appColor.backgroundColorBlack,
      showBackButton: showBackButton,
      showAction: showAction,
      actionWidget: actionWidget,
      gradient: gradient,
    );
  }
}
