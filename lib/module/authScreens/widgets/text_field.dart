import 'package:flutter/material.dart';

Widget textFieldWidget({
  required String title,
  required TextEditingController controller,
  required String hintText,
  required Function validation,
  IconData? icon,
  bool autoFocus = false,
  bool secure = false,
}) {
  return Padding(
    padding: const EdgeInsets.only(left: 18, right: 18),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        TextFormField(
          autofocus: autoFocus,
          controller: controller,
          obscureText: secure,
          validator: (value) => validation(value),
          decoration: InputDecoration(
            hintText: hintText,
            icon: Icon(icon, size: 18, color: Colors.blueGrey),
          ),
        ),
      ],
    ),
  );
}
