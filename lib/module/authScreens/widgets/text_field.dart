import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget TextFieldWidget({
  required String title,
  required TextEditingController controller,
  required String hintText,
  required Function validation,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title),
      SizedBox(height: 16),
      TextFormField(
        controller: controller,
        validator: (value) => validation(value),
        decoration: InputDecoration(hintText: hintText),
      ),
    ],
  );
}
