import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  final String assetPath;
  final VoidCallback onPressed;

  const CustomIconButton({super.key, required this.assetPath, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(5)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          child: Image.asset(assetPath, width: 24, height: 24),
        ),
      ),
    );
  }
}
