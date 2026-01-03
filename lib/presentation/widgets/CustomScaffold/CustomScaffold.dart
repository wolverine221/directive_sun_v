import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';

class CustomScaffold extends StatelessWidget {
  final Widget body;
  final AppBar? appBar;
  final bool resizeToAvoid;
  final bool extendBodyBehindAppBar;
  final bool noPadding;
  final Color? backgroundColor;

  const CustomScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.backgroundColor,
    this.extendBodyBehindAppBar = false,
    this.noPadding = false,
    this.resizeToAvoid = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColor = theme.extension<AppColors>()!;
    final isDark = theme.brightness == Brightness.dark;

    // -------------------------
    // BEAUTIFUL FINANCE GRADIENT
    // -------------------------
    final gradient = RadialGradient(
      radius: 1.0,
      tileMode: TileMode.clamp,
      stops: [0.1, 1.0],
      colors: isDark
          ? [appColor.appPrimary20, appColor.backgroundColor]
          : [appColor.appPrimary, appColor.appPrimaryDarker],
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: resizeToAvoid,
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        appBar: appBar,
        body: Container(
          decoration: BoxDecoration(gradient: gradient),
          padding: EdgeInsets.symmetric(horizontal: noPadding ? 0.w : 20.w),
          child: body,
        ),
      ),
    );
  }
}
