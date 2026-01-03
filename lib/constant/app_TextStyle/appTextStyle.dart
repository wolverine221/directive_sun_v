import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';

class AppTextStyles {
  // -------------------------
  // Resolve color from Theme Extension
  // -------------------------
  static Color _resolveColor(BuildContext context, {Color? color}) {
    if (color != null) return color;

    final colors = Theme.of(context).extension<AppColors>();
    return Theme.of(context).brightness == Brightness.dark
        ? (colors?.textPrimary ?? Colors.white)
        : (colors?.textPrimary ?? Colors.black87);
  }

  // -------------------------
  // Core TextStyle builder using ScreenUtil.sp
  // -------------------------
  static TextStyle _style({
    required BuildContext context,
    required double size,
    required FontWeight weight,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: Theme.of(context).textTheme.bodyMedium?.fontFamily,
      fontSize: size.sp,
      fontWeight: weight,
      color: _resolveColor(context, color: color),
      height: 1.2,
    );
  }

  // -------------------------
  // Base Weights
  // -------------------------
  static TextStyle regular(BuildContext context, double size, {Color? color}) =>
      _style(
        context: context,
        size: size,
        weight: FontWeight.w400,
        color: color,
      );

  static TextStyle medium(BuildContext context, double size, {Color? color}) =>
      _style(
        context: context,
        size: size,
        weight: FontWeight.w500,
        color: color,
      );

  static TextStyle semiBold(
    BuildContext context,
    double size, {
    Color? color,
  }) => _style(
    context: context,
    size: size,
    weight: FontWeight.w600,
    color: color,
  );

  static TextStyle bold(BuildContext context, double size, {Color? color}) =>
      _style(
        context: context,
        size: size,
        weight: FontWeight.w700,
        color: color,
      );

  static TextStyle extraBold(
    BuildContext context,
    double size, {
    Color? color,
  }) => _style(
    context: context,
    size: size,
    weight: FontWeight.w800,
    color: color,
  );

  // -------------------------
  // Font Size Variants (using sp)
  // -------------------------

  // XXS (10)
  static TextStyle xxsRegular(BuildContext context, {Color? color}) =>
      regular(context, 10, color: color);

  static TextStyle xxsMedium(BuildContext context, {Color? color}) =>
      medium(context, 10, color: color);

  static TextStyle xxsSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 10, color: color);

  static TextStyle xxsBold(BuildContext context, {Color? color}) =>
      bold(context, 10, color: color);

  // XS (12)
  static TextStyle xsRegular(BuildContext context, {Color? color}) =>
      regular(context, 12, color: color);

  static TextStyle xsMedium(BuildContext context, {Color? color}) =>
      medium(context, 12, color: color);

  static TextStyle xsSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 12, color: color);

  static TextStyle xsBold(BuildContext context, {Color? color}) =>
      bold(context, 12, color: color);

  // S (14)
  static TextStyle sRegular(BuildContext context, {Color? color}) =>
      regular(context, 14, color: color);

  static TextStyle sMedium(BuildContext context, {Color? color}) =>
      medium(context, 14, color: color);

  static TextStyle sSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 14, color: color);

  static TextStyle sBold(BuildContext context, {Color? color}) =>
      bold(context, 14, color: color);

  // M (16)
  static TextStyle mRegular(BuildContext context, {Color? color}) =>
      regular(context, 16, color: color);

  static TextStyle mMedium(BuildContext context, {Color? color}) =>
      medium(context, 16, color: color);

  static TextStyle mSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 16, color: color);

  static TextStyle mBold(BuildContext context, {Color? color}) =>
      bold(context, 16, color: color);

  // L (20)
  static TextStyle lRegular(BuildContext context, {Color? color}) =>
      regular(context, 20, color: color);

  static TextStyle lMedium(BuildContext context, {Color? color}) =>
      medium(context, 20, color: color);

  static TextStyle lSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 20, color: color);

  static TextStyle lBold(BuildContext context, {Color? color}) =>
      bold(context, 20, color: color);

  // XL (24)
  static TextStyle xlRegular(BuildContext context, {Color? color}) =>
      regular(context, 24, color: color);

  static TextStyle xlSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 24, color: color);

  static TextStyle xlBold(BuildContext context, {Color? color}) =>
      bold(context, 24, color: color);

  // XXL (32)
  static TextStyle xxlRegular(BuildContext context, {Color? color}) =>
      regular(context, 32, color: color);

  static TextStyle xxlSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 32, color: color);

  static TextStyle xxlBold(BuildContext context, {Color? color}) =>
      bold(context, 32, color: color);

  // XXXL (40)
  static TextStyle xxxlRegular(BuildContext context, {Color? color}) =>
      regular(context, 40, color: color);

  static TextStyle xxxlSemiBold(BuildContext context, {Color? color}) =>
      semiBold(context, 40, color: color);

  static TextStyle xxxlBold(BuildContext context, {Color? color}) =>
      bold(context, 40, color: color);

  // Huge (48)
  static TextStyle hugeRegular(BuildContext context, {Color? color}) =>
      regular(context, 48, color: color);

  static TextStyle hugeBold(BuildContext context, {Color? color}) =>
      bold(context, 48, color: color);

  // Giant (60)
  static TextStyle giantRegular(BuildContext context, {Color? color}) =>
      regular(context, 60, color: color);

  static TextStyle giantBold(BuildContext context, {Color? color}) =>
      bold(context, 60, color: color);
}
