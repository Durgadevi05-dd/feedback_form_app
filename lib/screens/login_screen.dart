import 'package:flutter/material.dart';

import 'register_screen.dart';
import 'feedback_form_page1.dart';
import 'feedback_report_screen.dart';
import 'forgot_password_screen.dart';

import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
const LoginScreen({super.key});

@override
State<LoginScreen> createState() =>
_LoginScreenState();
}

class _LoginScreenState
extends State<LoginScreen> {

bool obscurePassword = true;

String selectedRole = "User";

bool isHoveringLogin = false;

final emailController =
TextEditingController();

final passwordController =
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
            color:
                Colors.white.withOpacity(
                    0.08),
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
            color:
                Colors.white.withOpacity(
                    0.06),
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
            color:
                Colors.white.withOpacity(
                    0.05),
          ),
        ),
      ),

      Center(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(20),
          child: Container(
            width: 430,
            padding:
                const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(
                      28),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 25,
                  spreadRadius: 2,
                ),
              ],
            ),

            child: Column(
              children: [

                Container(
                  height: 90,
                  width: 90,
                  decoration:
                      BoxDecoration(
                    borderRadius:
                        BorderRadius
                            .circular(
                                25),
                    gradient:
                        const LinearGradient(
                      colors: [
                        Color(
                            0xFF4338CA),
                        Color(
                            0xFF6366F1),
                      ],
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color:
                            Color(
                                0x664338CA),
                        blurRadius:
                            35,
                        spreadRadius:
                            4,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons
                        .insights_rounded,
                    color:
                        Colors.white,
                    size: 45,
                  ),
                ),

                const SizedBox(
                    height: 20),

                const Text(
                  "SmartPulse",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                const SizedBox(
                    height: 8),

                const Text(
                  "Feedback Management System",
                  style: TextStyle(
                    color:
                        Colors.grey,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(
                    height: 28),

                DropdownButtonFormField<
                    String>(
                  value:
                      selectedRole,
                  decoration:
                      InputDecoration(
                    labelText:
                        "Login As",
                    prefixIcon:
                        const Icon(
                      Icons.person,
                    ),
                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  15),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "User",
                      child:
                          Text("User"),
                    ),
                    DropdownMenuItem(
                      value: "Admin",
                      child:
                          Text("Admin"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedRole =
                          value!;
                    });
                  },
                ),

                const SizedBox(
                    height: 18),

                TextField(
                  controller:
                      emailController,
                  decoration:
                      InputDecoration(
                    hintText:
                        "Email",
                    prefixIcon:
                        const Icon(
                      Icons
                          .email_outlined,
                    ),
                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  15),
                    ),
                  ),
                ),

                const SizedBox(
                    height: 18),

                TextField(
                  controller:
                      passwordController,
                  obscureText:
                      obscurePassword,
                  decoration:
                      InputDecoration(
                    hintText:
                        "Password",
                    prefixIcon:
                        const Icon(
                      Icons
                          .lock_outline,
                    ),
                    suffixIcon:
                        IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons
                                .visibility_off
                            : Icons
                                .visibility,
                      ),
                      onPressed:
                          () {
                        setState(
                            () {
                          obscurePassword =
                              !obscurePassword;
                        });
                      },
                    ),
                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  15),
                    ),
                  ),
                ),

                const SizedBox(height: 8),
Align(
  alignment: Alignment.centerRight,
  child: TextButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const ForgotPasswordScreen(),
        ),
      );
    },
    child: const Text(
      "Forgot Password?",
      style: TextStyle(
        color: Color(0xFF4338CA),
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
),
const SizedBox(height: 10),

MouseRegion(
  onEnter: (_) {
    setState(() {
      isHoveringLogin = true;
    });
  },
  onExit: (_) {
    setState(() {
      isHoveringLogin = false;
    });
  },
  child: AnimatedContainer(
    duration:
        const Duration(milliseconds: 200),
    transform: Matrix4.identity()
      ..scale(
        isHoveringLogin ? 1.03 : 1.0,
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

          if (emailController.text
                  .trim()
                  .isEmpty ||
              passwordController.text
                  .trim()
                  .isEmpty) {

            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content: Text(
                  "Please enter email and password",
                ),
                backgroundColor:
                    Colors.red,
              ),
            );
            return;
          }

          // ADMIN LOGIN
          if (selectedRole ==
              "Admin") {

            if (emailController.text
                        .trim() ==
                    "admin@gmail.com" &&
                passwordController.text
                        .trim() ==
                    "admin123") {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const FeedbackReportScreen(),
                ),
              );

            } else {

              ScaffoldMessenger.of(
                      context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    "Invalid Admin Credentials",
                  ),
                  backgroundColor:
                      Colors.red,
                ),
              );
            }

            return;
          }

          // USER LOGIN
          bool success =
              await AuthService
                  .loginUser(
            emailController.text
                .trim(),
            passwordController.text
                .trim(),
          );

          if (success) {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const FeedbackFormPage1(),
              ),
            );

          } else {

            ScaffoldMessenger.of(
                    context)
                .showSnackBar(
              const SnackBar(
                content: Text(
                  "Invalid Email or Password",
                ),
                backgroundColor:
                    Colors.red,
              ),
            );
          }
        },

        child: const Text(
          "Login",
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

const SizedBox(height: 25),

const Row(
  children: [
    Expanded(child: Divider()),
    Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 10,
      ),
      child: Text(
        "or continue with",
      ),
    ),
    Expanded(child: Divider()),
  ],
),

const SizedBox(height: 20),
Row(
  children: [

    Expanded(
      child: SizedBox(
        height: 50,
        child: OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(
              color: Color(0xFFE5E7EB),
            ),
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(14),
            ),
          ),
          child: const Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Icon(
                Icons.g_mobiledata,
                color: Colors.red,
                size: 28,
              ),
              SizedBox(width: 4),
              Text(
                "Google",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    ),

    const SizedBox(width: 12),

    Expanded(
      child: SizedBox(
        height: 50,
        child: OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(
              color: Color(0xFFE5E7EB),
            ),
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(14),
            ),
          ),
          child: const Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Icon(
                Icons.window,
                color: Color(0xFF0078D4),
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                "Microsoft",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ],
),

const SizedBox(height: 25),

Row(
  mainAxisAlignment:
      MainAxisAlignment.center,
  children: [

    const Text(
      "Don't have an account? ",
      style: TextStyle(
        color: Colors.grey,
        fontSize: 15,
      ),
    ),

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const RegisterScreen(),
          ),
        );
      },
      child: const Text(
        "Register",
        style: TextStyle(
          color: Color(0xFF4338CA),
          fontWeight: FontWeight.bold,
          fontSize: 15,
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

