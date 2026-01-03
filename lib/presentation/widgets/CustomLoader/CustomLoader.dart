import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';

class CustomLoader extends StatefulWidget {
  const CustomLoader({super.key, this.text, this.color});
  final Widget? text;
  final Color? color;
  @override
  State<StatefulWidget> createState() => CustomLoaderState();
}

class CustomLoaderState extends State<CustomLoader> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColor = theme.extension<AppColors>()!;
    return Scaffold(
      backgroundColor: widget.color ?? Colors.black38,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: LoadingAnimationWidget.inkDrop(size: 50, color: appColor.white)),
          widget.text == null ? const SizedBox() : widget.text!,
        ],
      ),
    );
  }
}
