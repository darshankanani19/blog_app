import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/module/authScreens/widgets/auth_text_field.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          final screenWidth = MediaQuery.of(context).size.width;
          final screenHeight = MediaQuery.of(context).size.height;
          final isMobile = screenWidth < 600;
          final cardWidth = isMobile ? screenWidth * 0.9 : 500.0;
          final iconSize = isMobile ? 50.0 : 60.0;
          final titleSize = isMobile ? 24.0 : 28.0;
          final subtitleSize = isMobile ? 12.0 : 14.0;

          return authProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Container(
                    height: screenHeight,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.blueGrey.shade700,
                          Colors.blueGrey.shade500,
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: isMobile ? 30 : 40),
                        Container(
                          padding: EdgeInsets.all(isMobile ? 16 : 20),
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha((0.95 * 255).toInt()),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.lock_outline,
                            size: iconSize,
                            color: Colors.blueGrey.shade700,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Welcome Back',
                          style: TextStyle(
                            fontSize: titleSize,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Login to your account',
                          style: TextStyle(
                            fontSize: subtitleSize,
                            color: Colors.white.withAlpha((0.8 * 255).toInt()),
                          ),
                        ),
                        SizedBox(height: isMobile ? 24 : 32),
                        Center(
                          child: Container(
                            width: cardWidth,
                            margin: EdgeInsets.symmetric(
                              horizontal: isMobile ? 16 : 0,
                            ),
                            padding: EdgeInsets.all(isMobile ? 20 : 24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withAlpha((0.1 * 255).toInt()),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Form(
                            key: formKey,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AuthTextFieldWidget(
                                  title: 'Email',
                                  controller: authProvider.emailController,
                                  hintText: 'Enter your email',
                                  validator: AuthProvider.validateEmail,
                                  icon: Icons.email_outlined,
                                ),
                                const SizedBox(height: 16),
                                AuthTextFieldWidget(
                                  title: 'Password',
                                  controller: authProvider.passwordController,
                                  hintText: 'Enter your password',
                                  validator: AuthProvider.validatePassword,
                                  icon: Icons.lock_outline,
                                  isPassword: true,
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      if (formKey.currentState!.validate()) {
                                        await authProvider.login();
                                        if (authProvider.isLoggedIn) {
                                          Navigator.pushNamedAndRemoveUntil(
                                            context,
                                            RouteName.home,
                                            (route) => false,
                                          );
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .clearSnackBars();
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Invalid email or password',
                                              ),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                        }
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blueGrey.shade700,
                                      padding: EdgeInsets.symmetric(
                                        vertical: isMobile ? 12 : 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      'Login',
                                      style: TextStyle(
                                        fontSize: isMobile ? 14 : 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        ),
                        SizedBox(height: isMobile ? 12 : 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isMobile ? 12 : 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  RouteName.register,
                                );
                              },
                              child: Text(
                                'Register',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: isMobile ? 12 : 14,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: isMobile ? 30 : 40),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
