import 'package:flutter/material.dart';

class NavigationHelper {
  static void safePop(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      // Jika tidak bisa pop (stack kosong), cek apakah ada route sebelumnya
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      // Jika masih tidak bisa, tidak lakukan apa-apa untuk menghindari crash
    }
  }

  static void safePopUntil(BuildContext context, RoutePredicate predicate) {
    Navigator.popUntil(context, predicate);
  }

  static void pushAndRemoveUntil(BuildContext context, Route<dynamic> route, RoutePredicate predicate) {
    Navigator.pushAndRemoveUntil(context, route, predicate);
  }
}