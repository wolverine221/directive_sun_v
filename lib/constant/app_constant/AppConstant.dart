import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:directive_sun/constant/app_TextStyle/appTextStyle.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';
import 'package:directive_sun/presentation/widgets/CustomButton/CustomButton.dart';
import 'package:directive_sun/presentation/widgets/CustomDatePicker/CustomDatePicker.dart';
import 'package:directive_sun/presentation/widgets/CustomDatePicker/model/date_locale.dart';

///dialog [ErrorType] on [Constants.showCustomPopupMessage]
enum ErrorType {
  success,
  defaultError,
  networkError,
  uploadError,
  saveError,
  authError,
}

enum SnackBarType { info, warning, error, success }

class Constants {
  ///WORDS

  static String supportEmail = "wolverinerizvin@gmail.com";
  static String supportPhone = "+91 9567307042";
  static String whatsappPhone = "+91 9567307042";

  ///DESIGN
  static Color greyBoxShade = Colors.grey.shade100;

  static topAreaHeight(context) {
    return SizedBox(height: MediaQuery.of(context).size.height / 14);
  }

  static Widget networkOrPlaceholder({
    required String? url,
    required String name,
    required AppColors appColor,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    IconData? icon,
  }) {
    // Check if URL is a valid image
    final isImage =
        url != null &&
        (url.endsWith('.png') || url.endsWith('.jpg') || url.endsWith('.jpeg'));

    if (isImage) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Image.network(
          url,
          fit: fit,
          width: width,
          height: height,
          // placeholder: (context, url) => Center(
          //   child: CircularProgressIndicator(color: appColor.appPrimary),
          // ),
          errorBuilder: (context, url, error) {
            return _placeholder(
              name: name,
              appColor: appColor,
              icon: icon,
              width: width,
              height: height,
            );
          },
        ),
      );
    } else {
      return _placeholder(
        name: name,
        appColor: appColor,
        icon: icon,
        width: width,
        height: height,
      );
    }
  }

  /// Private placeholder widget
  static Widget _placeholder({
    required String name,
    required AppColors appColor,
    IconData? icon,
    double? width,
    double? height,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF9B8CF2).withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: icon != null
            ? Icon(icon, color: appColor.appPrimary, size: (width ?? 40) * 0.5)
            : Text(
                name.length >= 2
                    ? name.substring(0, 2).toUpperCase()
                    : name.toUpperCase(),
                style: TextStyle(
                  fontSize: (width ?? 40) * 0.5,
                  fontWeight: FontWeight.bold,
                  color: appColor.appPrimary,
                ),
              ),
      ),
    );
  }

  static topAppBarHeight(context) {
    return SizedBox(height: MediaQuery.of(context).size.height / 8);
  }

  static EdgeInsets sidePadding = const EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 10,
  );

  static bottomNavSpace(context) {
    return SizedBox(height: MediaQuery.of(context).size.height / 8);
  }

  ///CONSTANTS

  static final whitespaceRE = RegExp(r"(?! )\s+| \s+");

  static String changeDateFormat(
    String inputDate,
    String inputFormat,
    String outputFormat,
  ) {
    try {
      final inputDateFormat = DateFormat(inputFormat);
      final outputDateFormat = DateFormat(outputFormat);
      final date = inputDateFormat.parse(inputDate);
      return outputDateFormat.format(date);
    } catch (e) {
      debugPrint('abc_changeDateFormat: $e');
      return ''; // Return an empty string if there's an error
    }
  }

  static Future<bool> checkStream(String url) async {
    try {
      final uri = Uri.parse(url);
      final request = await HttpClient().headUrl(uri);
      final response = await request.close();

      // 200 or 206 (partial content) means playable
      return (response.statusCode == 200 || response.statusCode == 206);
    } catch (e) {
      return false;
    }
  }

  static void showCustomSnackBar(
    String message, {
    SnackBarType type = SnackBarType.info,
  }) {
    final context = Get.context!;
    final appColor = Theme.of(context).extension<AppColors>()!;

    late Color backgroundColor;
    late Color textColor;
    late Color iconColor;
    late IconData icon;

    switch (type) {
      case SnackBarType.warning:
        backgroundColor = appColor.lightPrimary;
        textColor = appColor.textBlack;
        iconColor = appColor.textBlack;
        icon = Icons.warning_amber_rounded;
        break;

      case SnackBarType.error:
        backgroundColor = appColor.errorRed;
        textColor = appColor.white;
        iconColor = appColor.white;
        icon = Icons.error_outline;
        break;

      case SnackBarType.success:
        backgroundColor = appColor.lightGreen;
        textColor = appColor.textBlack;
        iconColor = appColor.textBlack;
        icon = Icons.check_circle_outline;
        break;

      case SnackBarType.info:
      default:
        backgroundColor = appColor.textGray; // light grey
        textColor = appColor.textBlack; // visible text!
        iconColor = appColor.textBlack;
        icon = Icons.info_outline;
        break;
    }

    Get.closeAllSnackbars();

    Get.showSnackbar(
      GetSnackBar(
        messageText: Text(
          message,
          style: AppTextStyles.xsRegular(context).copyWith(color: textColor),
        ),
        icon: Icon(icon, color: iconColor),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 3),
        borderRadius: 10,
        margin: const EdgeInsets.only(left: 12, right: 12, bottom: 64),
        snackPosition: SnackPosition.BOTTOM,
      ),
    );
  }

  static void displaySnackBar(
    String message,
    BuildContext context, {
    String? actionMessage,
    VoidCallback? onClick,
  }) {
    final AppColors appColor = Theme.of(context).extension<AppColors>()!;

    final snackBar = SnackBar(
      backgroundColor: Colors.transparent,
      // Transparent outer background
      elevation: 0,
      behavior: SnackBarBehavior.fixed,
      // Stay fixed at the bottom
      duration: const Duration(seconds: 2),
      content: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [appColor.appPrimary, appColor.appPrimary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white, fontSize: 14.0),
              ),
            ),
            if (actionMessage != null)
              TextButton(
                onPressed:
                    onClick ??
                    () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                child: Text(
                  actionMessage,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  // static String getInitials({String? fullName}) {
  //   var name = "";
  //   if (fullName == null || fullName.isEmpty) {
  //     name =
  //         "${Universal.userPayload.firstName.replaceAll(" ", "")} ${Universal.userPayload.middlename.replaceAll(" ", "")} ${Universal.userPayload.lastName.replaceAll(" ", "")}"
  //             .trim()
  //             .replaceAll(AppConstants.whitespaceRE, " ");
  //   } else {
  //     name = fullName;
  //   }
  //
  //   if (name.isEmpty) {
  //     return "";
  //   }
  //
  //   final parts = name.split(' ');
  //   final initials = [];
  //
  //   for (int i = 0; i < parts.length && initials.length < 3; i++) {
  //     final part = parts[i];
  //     if (part.isNotEmpty) {
  //       initials.add(part[0].toUpperCase());
  //     }
  //   }
  //
  //   return initials.isEmpty ? "" : initials.join();
  // }

  static bool isUnderage(DateTime birthDate) {
    final currentDate = DateTime.now();
    var ageDifference = currentDate.year - birthDate.year;

    if (currentDate.month < birthDate.month ||
        (currentDate.month == birthDate.month &&
            currentDate.day < birthDate.day)) {
      ageDifference--;
    }

    return ageDifference < 18;
  }

  static bool isNotNullOrEmpty(String? input) {
    if (input != null && input.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  static Widget dialogTitleTwo(
    String title,
    String subtitle, {
    String? value,
    TextAlign textAlign = TextAlign.left,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextStyles.sBold(Get.context!), // Your app style
                textAlign: textAlign,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: AppTextStyles.xsRegular(Get.context!),
                textAlign: textAlign,
              ),
              if (value != null) ...[
                const SizedBox(height: 8),
                Text(
                  value,
                  style: AppTextStyles.mSemiBold(Get.context!),
                  textAlign: textAlign,
                ),
              ],
            ],
          ).paddingSymmetric(vertical: 3.0),
        ),
      ],
    );
  }

  static customDatePicker({
    required BuildContext context,
    // required AppColors appColor,
    required Function(DateTime time) onConfirmOption,
    required DateTime minTime,
    required DateTime maxTime,
  }) {
    return DatePicker.showDatePicker(
      context,
      theme: MyDatePickerTheme(
        itemStyle: TextStyle(color: LightColors.appPrimaryDark),
        containerHeight: 210.0,
        doneStyle: TextStyle(color: LightColors.appPrimaryDark),
        backgroundColor: LightColors.sheetBgPrimary,
      ),
      showTitleActions: true,
      onConfirm: onConfirmOption,
      // currentTime: DateTime.now(),
      maxTime: maxTime,
      minTime: minTime,
      locale: LocaleType.en,
    );
  }

  static Future<void> showCustomAlertDialog({
    required BuildContext context,
    required String title,
    required Widget content,
    String cancelButtonText = "Close",
    VoidCallback? onCancel,
    String? secondaryButtonText,
    VoidCallback? onSecondaryTap,
  }) async {
    if (Get.isDialogOpen ?? false) Get.back();

    final bool isDark = Get.isDarkMode;
    final Color primaryColor = isDark
        ? DarkColors.appPrimary
        : LightColors.appPrimary;

    Get.dialog(
      Center(
        child: Card(
          elevation: 6,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(20),
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.7,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// --- TITLE ---
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 16),

                /// --- CONTENT ---
                Expanded(child: SingleChildScrollView(child: content)),
                const SizedBox(height: 20),

                /// --- BUTTONS ---
                Row(
                  children: [
                    /// CANCEL BUTTON
                    Expanded(
                      child: CustomButton(
                        onClick: onCancel ?? () => Navigator.of(context).pop(),
                        text: cancelButtonText,
                      ),
                    ),

                    /// SECONDARY BUTTON (OPTIONAL)
                    if (secondaryButtonText != null) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          onClick:
                              onSecondaryTap ??
                              () => Navigator.of(context).pop(),
                          text: secondaryButtonText,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  static Future<bool?> showCustomPopupTwoMessage(
    BuildContext context,
    String title,
    VoidCallback onConfirm,
    String message, {
    String cancelText = "Cancel",
    String confirmText = "OK",
    ErrorType errorType = ErrorType.defaultError,
  }) async {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }

    return await Get.dialog<bool>(
      Center(
        child: Card(
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Container(
            color: Colors.white,
            height: 190.h,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                /// ---------- TOP SECTION ----------
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Row(children: [getErrorWidgetByType(errorType, title)]),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const SizedBox(width: 60),
                          Flexible(
                            child: Text(
                              message,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                color: Color(0xff4e6378),
                              ),
                              textAlign: TextAlign.justify,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                /// ---------- BUTTONS ----------
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const SizedBox(width: 20),

                      /// CANCEL BUTTON
                      GestureDetector(
                        onTap: () => Get.back(result: false),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          height: 40,
                          width: 90,
                          child: Center(
                            child: Text(
                              cancelText,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// CONFIRM BUTTON
                      GestureDetector(
                        onTap: () {
                          Get.back(result: true);
                          onConfirm();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Get.isDarkMode
                                ? DarkColors.appPrimary
                                : LightColors.appPrimary,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          height: 40,
                          width: 90,
                          child: Center(
                            child: Text(
                              confirmText,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 17.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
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
      barrierDismissible: false,
    );
  }

  static Future<dynamic> showCustomPopupMessage(
    String? title,
    String message, {
    SnackPosition? snackPosition,
    Duration? duration,
    Color? bgColor,
    Color? textColor,
    Widget? mainButton,
    List<Widget>? actions,
    String? header,
    ErrorType errorType = ErrorType.defaultError,
    VoidCallback? additionalActionInButton,
    String? customTextForButton,
  }) async {
    // final actions = [];
    if (mainButton != null) actions?.add(mainButton);
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
    Get.dialog(
      Center(
        child: Card(
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(
            side: BorderSide.none,
            borderRadius: BorderRadius.circular(9),
          ),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Container(
            color: Colors.white,
            height: 170.h,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          getErrorWidgetByType(
                            ///
                            errorType,
                            title,
                          ),
                        ],
                      ),
                      // Row(
                      //   children: [
                      //     const SizedBox(
                      //       width: 60,
                      //     ),
                      //     Flexible(
                      //       child: Text(
                      //         title ?? '',
                      //         style: const TextStyle(
                      //           fontWeight: FontWeight.w700,
                      //           fontSize: 14,
                      //           color: Color(0xff4e6378),
                      //         ),
                      //       ),
                      //     )
                      //   ],
                      // ),
                      Row(
                        children: [
                          const SizedBox(width: 60),
                          Flexible(
                            child: Text(
                              message,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                color: Color(0xff4e6378),
                              ),
                              textAlign: TextAlign.justify,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const SizedBox(width: 60),
                      Flexible(
                        child: GestureDetector(
                          onTap: () {
                            Get.close(1);
                            if (additionalActionInButton != null) {
                              additionalActionInButton();
                            }
                          },
                          //Expanded(
                          //                   child: Row(
                          //                     crossAxisAlignment: CrossAxisAlignment.end,
                          //                     mainAxisAlignment: MainAxisAlignment.end,
                          //                     children: [
                          //                       Spacer(),
                          //                       Flexible(
                          //                         child: GradientButton(
                          //                           buttonWidth:   90,
                          //                           onClick: () {
                          //                             Get.close(1);
                          //                             if (additionalActionInButton != null) {
                          //                               additionalActionInButton();
                          //                             }
                          //                           },
                          //                           text: customTextForButton ?? 'Okay',
                          //                         ),
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 )
                          child: Container(
                            decoration: BoxDecoration(
                              color: Get.isDarkMode
                                  ? DarkColors.appPrimary
                                  : LightColors.appPrimary,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            height: 40,
                            width: 90,
                            child: Center(
                              child: Text(
                                customTextForButton ?? 'Okay',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 17.sp,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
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
      barrierDismissible: false,
    );
  }

  static String getFlag(String? countryCode) {
    if (countryCode != null && countryCode == "DOLLAR") {
      return "https://thoughtbox.io/dollar.png";
    }
    // return "https://www.countryflagicons.com/SHINY/48/$countryCode.png";
    return "https://flagsapi.com/$countryCode/shiny/48.png";
  }

  static Widget getErrorWidgetByType(ErrorType error, [String? title]) {
    IconData icon = Icons.error_outline;
    Color baseColor = const Color(0xffbad0de);
    Color mainColor = const Color(0xffe12d3a);
    String errorHead = 'Error';
    switch (error) {
      case ErrorType.defaultError:
        icon = Icons.error_outline;
        break;
      case ErrorType.success:
        icon = Icons.check_circle;
        errorHead = 'Success';
        baseColor = const Color(0xffe3f8e6);
        mainColor = const Color(0xff18981f);
        break;

      case ErrorType.networkError:
        icon = Icons.cell_tower;
        errorHead = 'Network Error';

        break;

      case ErrorType.uploadError:
        icon = Icons.cloud_off;
        errorHead = 'Upload Error';

        break;

      case ErrorType.authError:
        icon = Icons.pattern;
        errorHead = 'Authentication Error';

        break;

      case ErrorType.saveError:
        icon = Icons.save;
        errorHead = 'Save Error';

        break;

      default:
        icon = Icons.error_outline;
        break;
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(shape: BoxShape.circle, color: baseColor),
          margin: const EdgeInsets.only(right: 20),
          height: 40,
          width: 40,
          child: Icon(icon, color: mainColor, size: 25),
        ),
        Text(
          title ?? errorHead,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.grey.shade900,
          ),
        ),
      ],
    );
  }
}
