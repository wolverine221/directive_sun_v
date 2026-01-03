import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:form_field_validator/form_field_validator.dart' as formvalidate;
import 'package:directive_sun/constant/app_TextStyle/appTextStyle.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final bool obscureText;
  final bool idDone;
  final bool? isReadOnly;
  final bool? autoFocus;
  final formvalidate.FormFieldValidator<String>? validator;
  final Widget? suffixIcon;
  final Function? onFieldTap;
  final Function(String)? onChanged;
  final TextInputType? textInputType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization? textCapitalization;
  final int? maxLength;
  final FocusNode? focusNode;
  final TextDirection? textDirection;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.onFieldTap,
    this.obscureText = false,
    this.idDone = false,
    this.isReadOnly,
    this.autoFocus,
    this.validator,
    this.suffixIcon,
    this.onChanged,
    this.textInputType,
    this.inputFormatters,
    this.textCapitalization,
    this.maxLength,
    this.focusNode,
    this.textDirection,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppColors appColor = theme.extension<AppColors>()!;
    var baseTextStyle = AppTextStyles.xsRegular(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != "") ...[
          Text(
            label,
            style: TextStyle(color: appColor.textPrimary),
          ).paddingOnly(bottom: 5.0, left: 5.0),
        ],

        Center(
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            readOnly: isReadOnly ?? false,
            autofocus: autoFocus ?? false,
            keyboardType: textInputType,
            textCapitalization: textCapitalization ?? TextCapitalization.none,
            inputFormatters: [
              ...?inputFormatters,
              if (maxLength != null)
                LengthLimitingTextInputFormatter(maxLength),
            ],
            focusNode: focusNode,
            textDirection: textDirection,
            textInputAction: idDone
                ? TextInputAction.done
                : TextInputAction.next,
            style: baseTextStyle,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: appColor.white.withOpacity(0.9),
              border: InputBorder.none,
              labelStyle: baseTextStyle,
              hintStyle: baseTextStyle,
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100.r),
                borderSide: BorderSide(
                  color: Colors.redAccent.withAlpha(10),
                  width: 0.7,
                ),
              ),

              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100.r),
                borderSide: BorderSide(
                  color: Colors.redAccent.withAlpha(10),
                  width: 1.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100.r),
                borderSide: BorderSide(
                  color: appColor.white.withOpacity(0.9),
                  width: 0.2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100.r),
                borderSide: BorderSide(color: appColor.appPrimary, width: 0.2),
              ),
              errorStyle: TextStyle(color: Colors.redAccent),
              suffixIcon: suffixIcon,
            ),
            onTap: () {
              if (onFieldTap != null) onFieldTap!();
            },
            onChanged: onChanged,
            validator: validator,
          ),
        ),
      ],
    );
  }
}

// Name Validator - only letters and spaces, min 3 chars
MultiValidator nameValidator({String? errorMessage}) {
  return MultiValidator([
    RequiredValidator(errorText: errorMessage ?? "Please enter your full name"),
    PatternValidator(
      r'^[a-zA-Z ]+$',
      errorText: "Name can contain only letters and spaces",
    ),
    MinLengthValidator(
      3,
      errorText: "Name should be at least 3 characters long",
    ),
  ]);
}

// Mobile Validator - exactly 8 digits (adjust length if needed)
MultiValidator mobileValidator({String? errorMessage}) {
  return MultiValidator([
    RequiredValidator(
      errorText: errorMessage ?? "Please enter your contact number",
    ),
    PatternValidator(
      r'^[0-9]{10}$',
      errorText: "Mobile number should be exactly 10 digits",
    ),
  ]);
}

// Aadhaar Validator - exactly 12 digits
MultiValidator aadhaarValidator({String? errorMessage}) {
  return MultiValidator([
    RequiredValidator(
      errorText: errorMessage ?? "Please enter your Aadhaar Number",
    ),
    PatternValidator(
      r'^[0-9]{12}$',
      errorText: "Aadhaar number should be exactly 12 digits",
    ),
  ]);
}

// Experience Validator - must be a positive number (years)
String? experienceValidator(String? value) {
  if (value == null || value.isEmpty) return "Please enter your experience";
  final num? parsed = num.tryParse(value);
  if (parsed == null || parsed < 0)
    return "Experience must be a positive number";
  return null;
}

// Generic non-empty validator for skills, employer, about etc.
MultiValidator requiredTextValidator({String? errorMessage}) {
  return MultiValidator([
    RequiredValidator(errorText: errorMessage ?? "This field is required"),
  ]);
}

// Salary Validator - numeric and positive
String? salaryValidator(String? value, {String? errorMessage}) {
  if (value == null || value.isEmpty)
    return errorMessage ?? "Please enter salary";
  final num? parsed = num.tryParse(value);
  if (parsed == null || parsed < 0) return "Salary must be a positive number";
  return null;
}

// Location Validator - non-empty
MultiValidator locationValidator({String? errorMessage}) {
  return MultiValidator([
    RequiredValidator(errorText: errorMessage ?? "Please enter current city"),
  ]);
}

/// Validator for contact number: digits only, length 8-15 (adjust length as needed)
MultiValidator contactNumberValidator({String? fieldName}) {
  return MultiValidator([
    RequiredValidator(
      errorText: 'Please enter ${fieldName ?? "contact number"}',
    ),
    PatternValidator(
      r'^[0-9]{8,15}$',
      errorText: 'Enter a valid ${fieldName ?? "contact number"} (8-15 digits)',
    ),
  ]);
}

MultiValidator websiteValidator() {
  return MultiValidator([
    RequiredValidator(errorText: "Please enter your email id"),
    EmailValidator(errorText: "Enter a valid email id"),
  ]);
}

MultiValidator pinCodeValidator({String? fieldName}) {
  return MultiValidator([
    RequiredValidator(errorText: 'Please enter ${fieldName ?? "pin code"}'),
    PatternValidator(
      r'^[0-9]{4,10}$',
      errorText: '${fieldName ?? "Pin code"} must be numeric and 4-10 digits',
    ),
  ]);
}

String? numberOfStaffValidator(String? value) {
  if (value == null || value.isEmpty) return 'Please enter number of staff';
  final n = int.tryParse(value);
  if (n == null || n <= 0) return 'Number of staff must be a positive number';
  return null;
}

class InputFormattersHelper {
  static final RegExp _textOnly = RegExp(r'[a-zA-Z\s]');
  static final RegExp _textAndNumbers = RegExp(r'[a-zA-Z0-9\s]');
  static final RegExp _digitsOnly = RegExp(r'\d');

  // static final RegExp _websiteRegex = RegExp(r'^[\w\-]+(\.[\w\-]+)+.*$');

  static List<TextInputFormatter> textOnly({int? maxLength}) => [
    FilteringTextInputFormatter.allow(_textOnly),
    if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
  ];

  static List<TextInputFormatter> textAndNumbers({int? maxLength}) => [
    FilteringTextInputFormatter.allow(_textAndNumbers),
    if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
  ];

  static List<TextInputFormatter> digitsOnly({int? maxLength}) => [
    FilteringTextInputFormatter.allow(_digitsOnly),
    if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
  ];

  static List<TextInputFormatter> noFormat() => [];
}
