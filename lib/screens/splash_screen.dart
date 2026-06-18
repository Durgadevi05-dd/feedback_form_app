import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoAnimation;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _logoAnimation = Tween<double>(
      begin: 0.5,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.elasticOut,
      ),
    );

    _logoController.forward();

    Timer(const Duration(seconds: 6), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  Widget bubble({
    required double top,
    required double left,
    required double size,
  }) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget sparkle({
    required double top,
    required double left,
  }) {
    return Positioned(
      top: top,
      left: left,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.3, end: 1),
        duration: const Duration(seconds: 2),
        builder: (context, value, child) {
          return Opacity(
            opacity: value,
            child: const Icon(
              Icons.star,
              color: Colors.white70,
              size: 12,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
        child: Stack(
          children: [
            // Floating bubbles
            bubble(top: 100, left: 40, size: 60),
            bubble(top: 180, left: 300, size: 40),
            bubble(top: 400, left: 30, size: 80),
            bubble(top: 550, left: 280, size: 50),
            bubble(top: 700, left: 120, size: 70),

            // Sparkles
            sparkle(top: 120, left: 70),
            sparkle(top: 250, left: 320),
            sparkle(top: 450, left: 90),
            sparkle(top: 620, left: 280),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _logoAnimation,
                    child: Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(35),
                        border: Border.all(
                          color: Colors.white30,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.40),
                            blurRadius: 50,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.insights_rounded,
                        color: Colors.white,
                        size: 80,
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    "SmartPulse",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Empowering Feedback\nImproving Solutions",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 17,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 90),

                  SizedBox(
                    width: 250,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(seconds: 6),
                      builder: (context, value, child) {
                        String loadingText = "Initializing...";

                        if (value > 0.25) {
                          loadingText = "Loading Resources...";
                        }

                        if (value > 0.60) {
                          loadingText =
                              "Preparing Feedback System...";
                        }

                        if (value > 0.90) {
                          loadingText = "Almost Ready...";
                        }

                        return Column(
                          children: [
                            LinearProgressIndicator(
                              value: value,
                              minHeight: 8,
                              borderRadius:
                                  BorderRadius.circular(20),
                              backgroundColor: Colors.white24,
                              valueColor:
                                  const AlwaysStoppedAnimation(
                                Colors.white,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              "Loading ${(value * 100).toInt()}%",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              loadingText,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const Positioned(
              bottom: 25,
              left: 0,
              right: 0,
              child: Text(
                "Version 1.0.0",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}