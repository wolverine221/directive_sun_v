import 'package:flutter/material.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;

  const GradientText({required this.text, required this.style});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppColors appColor = theme.extension<AppColors>()!;
    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          colors: [appColor.appPrimary, appColor.appPrimaryDark],
          // Gradient colors
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(bounds);
      },
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: style, // The color is ignored by ShaderMask
      ),
    );
  }
}
