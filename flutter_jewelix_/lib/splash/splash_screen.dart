
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter_jewelix_/welcome%20screen/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Logo Animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward();

    // Navigate after 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WelcomeScreen(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF191A20),
              Color(0xFF101827),
              Color(0xFF191A20),
            ],
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Animated Logo
            ScaleTransition(
              scale: _scaleAnimation,

              child: FadeTransition(
                opacity: _fadeAnimation,

                child: Container(
                  height: 85,
                  width: 85,

                  decoration: BoxDecoration(
                    color: const Color(0xFF003FAD),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.35),
                        blurRadius: 25,
                        spreadRadius: 3,
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.diamond,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // App Name
            FadeTransition(
              opacity: _fadeAnimation,

              child: const Text(
                "CaratLens",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 7),

            // Subtitle
            const Text(
              "ASSAY VAULT",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 11,
                letterSpacing: 3,
              ),
            ),

            const SizedBox(height: 45),

            // Loading Indicator
            const SizedBox(
              width: 100,
              child: LinearProgressIndicator(
                backgroundColor: Color(0xFF383B48),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color(0xFF477BFF),
                ),
                minHeight: 3,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "AI JEWELLERY IDENTIFICATION",
              style: TextStyle(
                color: Colors.white54,
                fontSize: 9,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Temporary Next Screen
class NextScreen extends StatelessWidget {
  const NextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Welcome to CaratLens"),
      ),
    );
  }
}
