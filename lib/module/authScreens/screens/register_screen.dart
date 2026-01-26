import 'package:blog_app/core/provider/auth_provider.dart';
import 'package:blog_app/module/authScreens/widgets/auth_text_field.dart';
import 'package:blog_app/utils/string/route_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
                            Icons.person_add_outlined,
                            size: iconSize,
                            color: Colors.blueGrey.shade700,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: titleSize,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Join us today',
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
                                  color: Colors.black.withAlpha(
                                    (0.1 * 255).toInt(),
                                  ),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),

                            child: SingleChildScrollView(
                              scrollDirection: Axis.vertical,
                              child: Form(
                                key: formKey,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    AuthTextFieldWidget(
                                      title: 'Full Name',
                                      controller: authProvider.nameController,
                                      hintText: 'Enter your full name',
                                      validator: AuthProvider.validateName,
                                      icon: Icons.person_outline,
                                      autoFocus: true,
                                    ),
                                    const SizedBox(height: 16),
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
                                      controller:
                                          authProvider.passwordController,
                                      hintText: 'Enter your password',
                                      validator: AuthProvider.validatePassword,
                                      icon: Icons.lock_outline,
                                      isPassword: true,
                                    ),
                                    const SizedBox(height: 16),
                                    AuthTextFieldWidget(
                                      title: 'Phone',
                                      controller: authProvider.phoneController,
                                      hintText: 'Enter your phone number',
                                      validator: AuthProvider.validatePhone,
                                      icon: Icons.phone_outlined,
                                      keyboardType: TextInputType.phone,
                                    ),
                                    const SizedBox(height: 24),
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: () async {
                                          if (formKey.currentState!
                                              .validate()) {
                                            await authProvider.register();
                                            if (authProvider.isLoggedIn) {
                                              Navigator.pushNamedAndRemoveUntil(
                                                context,
                                                RouteName.home,
                                                (route) => false,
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
                                                    'Registration failed. Please check your details.',
                                                  ),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                            }
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              Colors.blueGrey.shade700,
                                          padding: EdgeInsets.symmetric(
                                            vertical: isMobile ? 12 : 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Register',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: isMobile ? 14 : 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: isMobile ? 12 : 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account? ',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isMobile ? 12 : 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, RouteName.login);
                              },
                              child: Text(
                                'Login',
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
