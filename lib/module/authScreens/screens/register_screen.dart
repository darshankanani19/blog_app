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
                : Card(
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.8,
                      width: MediaQuery.of(context).size.width * 0.95,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade50,
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                      child: Center(
                        child: Form(
                          key: formKey,
                          child: ListView(
                            children: [
                              Center(
                                child: Text(
                                  "Register",
                                  style: TextStyle(
                                    color: Colors.blueGrey,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),
                              SizedBox(height: 12),
                              textFieldWidget(
                                title: "Name",
                                controller: authProvider.nameController,
                                hintText: "Enter Name",
                                icon: Icons.edit,
                                autoFocus: true,

                                validation: AuthProvider.validateName,
                              ),
                              SizedBox(height: 8),

                              textFieldWidget(
                                title: "Email",
                                icon: Icons.email,
                                controller: authProvider.emailController,
                                hintText: "Enter Email",
                                validation: AuthProvider.validateEmail,
                              ),
                              SizedBox(height: 8),

                              textFieldWidget(
                                title: "Password",
                                icon: Icons.password,
                                secure: true,
                                controller: authProvider.passwordController,
                                hintText: "Enter Password",
                                validation: AuthProvider.validatePassword,
                              ),
                              SizedBox(height: 8),
                              textFieldWidget(
                                title: "Phone",
                                icon: Icons.phone,
                                controller: authProvider.phoneController,
                                hintText: "Enter Phone",
                                keyboardType: TextInputType.phone,
                                validation: AuthProvider.validatePhone,
                              ),
                              SizedBox(height: 12),

                              Center(
                                child: InkWell(
                                  onTap: () async {
                                    if (formKey.currentState!.validate()) {
                                      await authProvider.register();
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
                                              "Enter correct Details",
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
                                    child: Center(child: Text("Register")),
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
                                      RouteName.login,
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
                                    child: Center(child: Text("Login")),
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
