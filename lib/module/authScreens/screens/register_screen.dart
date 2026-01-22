import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/module/authScreens/widgets/text_field.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    var formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Consumer(
        builder: (context, AuthProvider authProvider, child) {
          return Center(
            child: authProvider.isLoading
                ? CircularProgressIndicator()
                : Form(
                    key: formKey,
                    child: ListView(
                      children: [
                        TextFieldWidget(
                          title: "Name",
                          controller: authProvider.nameController,
                          hintText: "Enter Name",
                          validation: AuthProvider.validateName,
                        ),
                        TextFieldWidget(
                          title: "Email",
                          controller: authProvider.emailController,
                          hintText: "Enter Email",
                          validation: AuthProvider.validateEmail,
                        ),
                        TextFieldWidget(
                          title: "Password",
                          controller: authProvider.passwordController,
                          hintText: "Enter Password",
                          validation: AuthProvider.validatePassword,
                        ),
                        TextFieldWidget(
                          title: "Phone",
                          controller: authProvider.phoneController,
                          hintText: "Enter Phone",
                          validation: AuthProvider.validatePhone,
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              await authProvider.register();
                              if (authProvider.isLoggedIn) {
                                Navigator.pushNamed(context, RouteName.home);
                              } else {
                                ScaffoldMessenger.of(context).clearSnackBars();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Registration failed"),
                                  ),
                                );
                              }
                            }
                          },
                          child: Text("Register"),
                        ),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}
