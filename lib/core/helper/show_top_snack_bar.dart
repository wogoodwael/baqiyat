import 'package:flutter/material.dart';

void showTopSnackBar(String message, BuildContext context) {
  final double verticalOffset = MediaQuery.of(context).size.height * 0.8;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, textAlign: TextAlign.center),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(
        bottom: verticalOffset,
        right: 16,
        left: 16,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 4,
      backgroundColor: Colors.redAccent,
      duration: const Duration(seconds: 2),
    ),
  );
}
