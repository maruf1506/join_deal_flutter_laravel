import 'package:flutter/material.dart';
import 'package:hashnex/constant.dart';

class MyCustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double borderRadius;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const MyCustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = 12,
    this.fontSize = 16,
    this.padding = const EdgeInsets.symmetric(vertical: 14),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          padding: padding,
        ),
        child: isLoading
            ? SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            strokeWidth: 2.5,
          ),
        )
            : Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            color: bgMainColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
