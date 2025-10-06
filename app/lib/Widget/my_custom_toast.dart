import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class MyCustomToast {
  late FToast _fToast;

  MyCustomToast._create(BuildContext context) {
    _fToast = FToast();
    _fToast.init(context);
  }

  // Factory constructor বা static method
  static MyCustomToast init(BuildContext context) {
    return MyCustomToast._create(context);
  }

  void showToast({
    required String message,
    IconData? icon,
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    Duration duration = const Duration(seconds: 2),
    ToastGravity gravity = ToastGravity.BOTTOM,
  }) {
    Widget toast = Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 14.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: textColor),
            SizedBox(width: 12),
          ],
          Flexible(
            child: Text(
              message,
              style: TextStyle(color: textColor, fontSize: 16),
            ),
          ),
        ],
      ),
    );

    _fToast.showToast(
      child: toast,
      gravity: gravity,
      toastDuration: duration,
    );
  }
}
