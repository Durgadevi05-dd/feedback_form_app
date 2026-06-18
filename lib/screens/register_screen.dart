import 'package:flutter/material.dart';
import 'login_screen.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  bool isHoveringRegister = false;

  final fullNameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF4338CA),
                  Color(0xFF6366F1),
                  Color(0xFF06B6D4),
                ],
              ),
            ),
          ),

          Positioned(
            top: 120,
            left: 40,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),

          Positioned(
            bottom: 120,
            left: 30,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),

          Positioned(
            top: 280,
            right: 50,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),

          Center(
            child: SingleChildScrollView(
              child: Container(
                width: 400,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 25,
                      spreadRadius: 2,
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(22),
                        gradient:
                            const LinearGradient(
                          colors: [
                            Color(0xFF4338CA),
                            Color(0xFF6366F1),
                          ],
                        ),
                      ),
                      child: const Icon(
                        Icons.insights_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      "SmartPulse",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      "Create your account",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller:
                          fullNameController,
                      decoration:
                          InputDecoration(
                        hintText: "Full Name",
                        prefixIcon: const Icon(
                          Icons.person_outline,
                        ),
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller:
                          emailController,
                      decoration:
                          InputDecoration(
                        hintText: "Email",
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                        ),
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller:
                          passwordController,
                      obscureText:
                          obscurePassword,
                      decoration:
                          InputDecoration(
                        hintText: "Password",
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                        ),
                        suffixIcon:
                            IconButton(
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              obscurePassword =
                                  !obscurePassword;
                            });
                          },
                        ),
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextField(
                      controller:
                          confirmPasswordController,
                      obscureText:
                          obscureConfirmPassword,
                      decoration:
                          InputDecoration(
                        hintText:
                            "Confirm Password",
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                        ),
                        suffixIcon:
                            IconButton(
                          icon: Icon(
                            obscureConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              obscureConfirmPassword =
                                  !obscureConfirmPassword;
                            });
                          },
                        ),
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),
                    MouseRegion(
  onEnter: (_) {
    setState(() {
      isHoveringRegister = true;
    });
  },
  onExit: (_) {
    setState(() {
      isHoveringRegister = false;
    });
  },
  child: AnimatedContainer(
    duration:
        const Duration(milliseconds: 200),
    transform: Matrix4.identity()
      ..scale(
        isHoveringRegister ? 1.03 : 1.0,
      ),
    child: SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
              const Color(0xFF4338CA),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(15),
          ),
        ),
        onPressed: () async {

          if (fullNameController.text
                  .trim()
                  .isEmpty ||
              emailController.text
                  .trim()
                  .isEmpty ||
              passwordController.text
                  .trim()
                  .isEmpty ||
              confirmPasswordController.text
                  .trim()
                  .isEmpty) {

            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content: Text(
                  "Please fill all fields",
                ),
                backgroundColor:
                    Colors.red,
              ),
            );
            return;
          }

          if (passwordController.text !=
              confirmPasswordController
                  .text) {

            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content: Text(
                  "Passwords do not match",
                ),
                backgroundColor:
                    Colors.red,
              ),
            );
            return;
          }

          final success =
              await AuthService
                  .registerUser(
            UserModel(
              name:
                  fullNameController.text
                      .trim(),
              email:
                  emailController.text
                      .trim(),
              password:
                  passwordController.text
                      .trim(),
            ),
          );

          if (!success) {

            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content: Text(
                  "Email already exists",
                ),
                backgroundColor:
                    Colors.red,
              ),
            );
            return;
          }

          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content: Text(
                "Registration Successful",
              ),
              backgroundColor:
                  Colors.green,
            ),
          );

          Future.delayed(
            const Duration(seconds: 1),
            () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const LoginScreen(),
                ),
              );
            },
          );
        },
        child: const Text(
          "Register",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    ),
  ),
),

const SizedBox(height: 20),

Row(
  mainAxisAlignment:
      MainAxisAlignment.center,
  children: [
    const Text(
      "Already have an account? ",
      style: TextStyle(
        color: Colors.grey,
      ),
    ),
    GestureDetector(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const LoginScreen(),
          ),
        );
      },
      child: const Text(
        "Login",
        style: TextStyle(
          color: Color(0xFF4338CA),
          fontWeight:
              FontWeight.bold,
        ),
      ),
    ),
  ],
),
],
),
),
),
),
],
),
);
}
}