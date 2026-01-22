import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/module/authScreens/widgets/text_field.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                      scrollDirection: Axis.vertical,
                      children: [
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
                        ElevatedButton(
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              await authProvider.login();
                              if (authProvider.isLoggedIn) {
                                Navigator.pushNamed(context, RouteName.home);
                              } else {
                                ScaffoldMessenger.of(context).clearSnackBars();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Invalid email or password"),
                                  ),
                                );
                              }
                            }
                          },
                          child: Text("Login"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, RouteName.register);
                          },
                          child: Text("Register"),
                        ),
                        SizedBox(height: 40),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}
