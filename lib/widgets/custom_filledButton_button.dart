import 'package:flutter/material.dart';

class CustomFilledButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Color backgroundColor;
  final Color borderColor;
  final double borderRadius;
  final Size minimumSize;
  final ButtonStyle? style;

  const CustomFilledButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.backgroundColor = const Color(0xff204F38),
    this.style,
    this.borderColor = const Color(0xff204F38),
    this.borderRadius = 24,
    this.minimumSize = const Size(double.infinity, 50),
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        minimumSize: minimumSize,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
