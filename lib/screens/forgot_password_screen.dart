import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'login_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({
    super.key,
  });

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  final emailController =
      TextEditingController();

  final newPasswordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Forgot Password",
        ),
        backgroundColor:
            const Color(0xFF4338CA),
        foregroundColor:
            Colors.white,
      ),

      body: Stack(
        children: [

          Container(
            width: double.infinity,
            height: double.infinity,

            decoration:
                const BoxDecoration(
              gradient:
                  LinearGradient(
                begin:
                    Alignment.topLeft,
                end:
                    Alignment.bottomRight,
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
              decoration:
                  BoxDecoration(
                shape:
                    BoxShape.circle,
                color: Colors.white
                    .withOpacity(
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
              decoration:
                  BoxDecoration(
                shape:
                    BoxShape.circle,
                color: Colors.white
                    .withOpacity(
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
              decoration:
                  BoxDecoration(
                shape:
                    BoxShape.circle,
                color: Colors.white
                    .withOpacity(
                        0.05),
              ),
            ),
          ),

          Center(
            child:
                SingleChildScrollView(
              padding:
                  const EdgeInsets.all(
                      20),

              child: Container(
                width: 420,

                padding:
                    const EdgeInsets
                        .all(24),

                decoration:
                    BoxDecoration(
                  color:
                      Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                              24),

                  boxShadow: const [
                    BoxShadow(
                      color:
                          Colors.black12,
                      blurRadius:
                          25,
                      spreadRadius:
                          2,
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,

                  children: [

                    const Icon(
                      Icons.lock_reset,
                      size: 70,
                      color: Color(
                          0xFF4338CA),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    const Text(
                      "Reset Password",
                      style:
                          TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    const Text(
                      "Enter your registered email and new password.",
                      textAlign:
                          TextAlign
                              .center,
                    ),

                    const SizedBox(
                      height: 25,
                    ),
                    TextField(
  controller:
      emailController,

  decoration:
      InputDecoration(
    labelText:
        "Email",

    prefixIcon:
        const Icon(
      Icons.email,
    ),

    border:
        OutlineInputBorder(
      borderRadius:
          BorderRadius
              .circular(
                  12),
    ),
  ),
),

const SizedBox(
  height: 15,
),

TextField(
  controller:
      newPasswordController,

  obscureText:
      obscurePassword,

  decoration:
      InputDecoration(
    labelText:
        "New Password",

    prefixIcon:
        const Icon(
      Icons.lock,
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
          BorderRadius
              .circular(
                  12),
    ),
  ),
),

const SizedBox(
  height: 15,
),

TextField(
  controller:
      confirmPasswordController,

  obscureText:
      obscureConfirmPassword,

  decoration:
      InputDecoration(
    labelText:
        "Confirm Password",

    prefixIcon:
        const Icon(
      Icons.lock_outline,
    ),

    suffixIcon:
        IconButton(
      icon: Icon(
        obscureConfirmPassword
            ? Icons
                .visibility_off
            : Icons
                .visibility,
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
          BorderRadius
              .circular(
                  12),
    ),
  ),
),

const SizedBox(
  height: 25,
),

SizedBox(
  width:
      double.infinity,
  height: 55,

  child:
      ElevatedButton(

    style:
        ElevatedButton
            .styleFrom(
      backgroundColor:
          const Color(
              0xFF4338CA),
      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius
                .circular(
                    15),
      ),
    ),
    onPressed: () async {

  if (emailController.text
          .trim()
          .isEmpty ||
      newPasswordController.text
          .trim()
          .isEmpty ||
      confirmPasswordController
          .text
          .trim()
          .isEmpty) {

    ScaffoldMessenger.of(
            context)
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

  if (newPasswordController
          .text !=
      confirmPasswordController
          .text) {

    ScaffoldMessenger.of(
            context)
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

  bool exists =
      await AuthService
          .emailExists(
    emailController.text
        .trim(),
  );

  if (!exists) {

    ScaffoldMessenger.of(
            context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Email not found",
        ),
        backgroundColor:
            Colors.red,
      ),
    );

    return;
  }

  await AuthService
      .updatePassword(
    emailController.text
        .trim(),
    newPasswordController
        .text
        .trim(),
  );

  if (!context.mounted) {
    return;
  }

  ScaffoldMessenger.of(
          context)
      .showSnackBar(
    const SnackBar(
      content: Text(
        "Password Updated Successfully",
      ),
      backgroundColor:
          Colors.green,
    ),
  );

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) =>
          const LoginScreen(),
    ),
  );
},

child: const Text(
  "Reset Password",
  style: TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight:
        FontWeight.bold,
  ),
),
),
),

const SizedBox(
  height: 15,
),

TextButton(
  onPressed: () {
    Navigator.pop(
      context,
    );
  },
  child: const Text(
    "Back to Login",
    style: TextStyle(
      color:
          Color(0xFF4338CA),
      fontWeight:
          FontWeight.bold,
    ),
  ),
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