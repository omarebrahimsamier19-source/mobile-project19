import 'package:flutter/material.dart';
import 'package:final_ieee/data/app_state.dart';
InputDecoration boxDecoration(String hint, {Widget? suffix}) {
  OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: color, width: width),
      );
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: Colors.grey),
    suffixIcon: suffix,
    fillColor: darkMode.value ? Colors.grey.shade800 : Colors.grey.shade300,
    filled: true,
    enabledBorder: border(Colors.grey, 1),
    focusedBorder: border(Colors.green, 2),
    errorBorder: border(Colors.red, 2),
    focusedErrorBorder: border(Colors.red, 2),
  );
}

Widget fieldLabel(String text) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: .bold)),
    );

extension EmailValidator on String {
  bool isValidEmail() =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[a-zA-Z]{2,}$').hasMatch(this);
}
