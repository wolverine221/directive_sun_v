import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:directive_sun/constant/app_TextStyle/appTextStyle.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onClick;
  final double? fontSize;
  final double? buttonWidth;
  final double? buttonHeight;
  final double? padding;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FontWeight? fontWeight;
  final Color? textColor;
  final bool? isEnabled;
  final bool isLoading;
  final double? radius;

  const CustomButton({
    super.key,
    required this.onClick,
    required this.text,
    this.fontSize,
    this.buttonWidth,
    this.buttonHeight,
    this.fontWeight,
    this.textColor,
    this.padding,
    this.prefixIcon,
    this.suffixIcon,
    this.isEnabled,
    this.radius,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColor = theme.extension<AppColors>()!;
    final bool enabled = isEnabled ?? true;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: SizedBox(
          width: buttonWidth ?? MediaQuery.of(context).size.width * 0.9,
          height: buttonHeight,
          child: GestureDetector(
            onTap: enabled ? onClick : null,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: padding ?? 15),
              decoration: BoxDecoration(
                gradient: enabled
                    ? LinearGradient(
                        colors: [appColor.appPrimary, appColor.appPrimaryDark],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: enabled ? null : appColor.appPrimary20,
                borderRadius: BorderRadius.circular(radius ?? 20.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (prefixIcon != null) ...[
                    prefixIcon!,
                    const SizedBox(width: 5),
                  ],
                  Flexible(
                    child: isLoading
                        ? CupertinoActivityIndicator(radius: radius ?? 13)
                        : Text(
                            text,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.sRegular(context).copyWith(
                              color: textColor ?? appColor.white,
                              fontSize: fontSize ?? 16,
                              fontWeight: fontWeight ?? FontWeight.w600,
                            ),
                          ),
                  ),
                  if (suffixIcon != null) ...[
                    const SizedBox(width: 5),
                    suffixIcon!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
