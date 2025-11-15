import 'package:flutter/material.dart';

class CustomFilledButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Color backgroundColor;
  final Color borderColor;
  final double borderRadius;
  final Size minimumSize;

  const CustomFilledButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.backgroundColor = const Color(0xff204F38),
    this.borderColor = const Color(0xff204F38),
    this.borderRadius = 24,
    this.minimumSize = const Size(double.infinity, 50),
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor,
        side: BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        minimumSize: minimumSize,
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
