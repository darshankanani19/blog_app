import 'package:flutter/material.dart';

Future<Widget> authButton({
  required VoidCallback? onPressed,
  required String text,
}) async {
  return InkWell(
    onTap: onPressed,

    child: Container(
      height: 20,
      width: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
      child: Text(text),
    ),
  );
}
