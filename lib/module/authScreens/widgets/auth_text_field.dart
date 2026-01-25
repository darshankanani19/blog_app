import 'package:flutter/material.dart';

class AuthTextFieldWidget extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?) validator;
  final IconData? icon;
  final bool autoFocus;
  final bool isPassword;
  final TextInputType keyboardType;
  final ValueNotifier<bool> _obscureText = ValueNotifier(true);

  AuthTextFieldWidget({
    super.key,
    required this.title,
    required this.controller,
    required this.hintText,
    required this.validator,
    this.icon,
    this.autoFocus = false,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          ValueListenableBuilder<bool>(
            valueListenable: _obscureText,
            builder: (context, obscureText, child) {
              return TextFormField(
                controller: controller,
                autofocus: autoFocus,
                obscureText: isPassword ? obscureText : false,
                keyboardType: keyboardType,
                validator: validator,
                decoration: InputDecoration(
                  hintText: hintText,
                  prefixIcon: icon != null
                      ? Icon(icon, color: Colors.blueGrey)
                      : null,
                  suffixIcon: isPassword
                      ? IconButton(
                          icon: Icon(
                            obscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            _obscureText.value = !_obscureText.value;
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Colors.deepPurple,
                      width: 1.5,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.red),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
