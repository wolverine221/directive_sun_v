import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';

class IconGradientShader extends StatelessWidget {
  final Widget child;
  final Gradient? gradient;
  final BlendMode blendMode;

  const IconGradientShader({
    super.key,
    required this.child,
    this.gradient,
    this.blendMode = BlendMode.srcIn,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppColors appColor = theme.extension<AppColors>()!;
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return (gradient ??
                LinearGradient(
                  colors: [appColor.appPrimary, appColor.appPrimarySecondary],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ))
            .createShader(bounds);
      },
      blendMode: blendMode,
      child: child,
    );
  }
}
