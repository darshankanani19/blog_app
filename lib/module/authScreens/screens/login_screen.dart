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
      body: Consumer<AuthProvider>(
        builder: (context, AuthProvider authProvider, child) {
          return Center(
            child: authProvider.isLoading
                ? CircularProgressIndicator()
                : Card(
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.6,
                      width: MediaQuery.of(context).size.width * 0.95,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade50,
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                      child: Center(
                        child: Form(
                          key: formKey,

                          child: ListView(
                            physics: BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            children: [
                              Center(
                                child: Text(
                                  "Login",
                                  style: TextStyle(
                                    color: Colors.blueGrey,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),

                              textFieldWidget(
                                title: "Email",
                                controller: authProvider.emailController,
                                hintText: "Enter Email",
                                validation: AuthProvider.validateEmail,
                                icon: Icons.email,
                                autoFocus: true,
                              ),
                              SizedBox(height: 10),
                              textFieldWidget(
                                title: "Password",
                                controller: authProvider.passwordController,
                                hintText: "Enter Password",
                                icon: Icons.password,
                                secure: true,
                                validation: AuthProvider.validatePassword,
                              ),
                              SizedBox(height: 8),

                              Center(
                                child: InkWell(
                                  onTap: () async {
                                    if (formKey.currentState!.validate()) {
                                      await authProvider.login();
                                      if (authProvider.isLoggedIn) {
                                        Navigator.pushNamed(
                                          context,
                                          RouteName.home,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).clearSnackBars();
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Invalid email or password",
                                            ),
                                          ),
                                        );
                                      }
                                    }
                                  },

                                  child: Container(
                                    height: 40,

                                    width:
                                        MediaQuery.of(context).size.width * 0.8,
                                    decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        bottomRight: Radius.circular(20),
                                      ),
                                    ),
                                    child: Center(child: Text("Login")),
                                  ),
                                ),
                              ),

                              SizedBox(height: 18),

                              Align(
                                alignment: Alignment.bottomCenter,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      RouteName.register,
                                    );
                                  },

                                  child: Container(
                                    height: 40,
                                    width:
                                        MediaQuery.of(context).size.width * 0.8,
                                    decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(20),
                                        bottomLeft: Radius.circular(20),
                                      ),
                                    ),
                                    child: Center(child: Text("Register")),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
