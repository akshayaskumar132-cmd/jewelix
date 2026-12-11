
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/login/login.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color blue = Color(0xFF003FAD);
  static const Color background = Color(0xFF191A20);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),

                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 20,
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      const SizedBox(height: 25),

                      // LOGO
                      Container(
                        height: 90,
                        width: 90,

                        decoration: BoxDecoration(
                          color: blue,
                          borderRadius: BorderRadius.circular(20),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withValues(alpha: 0.25),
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

                      const SizedBox(height: 20),

                      // APP NAME
                      const Text(
                        "CaratLens",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        "A S S A Y   V A U L T",
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 10,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // JEWELLERY IMAGE SECTION
                      Container(
                        width: double.infinity,
                        height: 190,

                        decoration: BoxDecoration(
                          color: const Color(0xFF252B38),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.white12,
                          ),
                        ),

                        child: const Center(
                          child: Icon(
                            Icons.diamond_outlined,
                            color: Color(0xFF6D9AFF),
                            size: 95,
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // WELCOME TITLE
                      const Text(
                        "Welcome to CaratLens",
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // DESCRIPTION
                      const Text(
                        "Discover the intelligence behind every piece. "
                        "Identify jewellery, analyze gemstones and "
                        "manage your inventory with AI technology.",

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.6,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // FEATURES
                      Row(
                        children: const [

                          Expanded(
                            child: FeatureItem(
                              icon: Icons.camera_alt_outlined,
                              title: "AI Scanning",
                            ),
                          ),

                          Expanded(
                            child: FeatureItem(
                              icon: Icons.diamond_outlined,
                              title: "Gem Analysis",
                            ),
                          ),

                          Expanded(
                            child: FeatureItem(
                              icon: Icons.inventory_2_outlined,
                              title: "Smart Vault",
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // GET STARTED BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/register',
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue,
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),

                          child: const Text(
                            "Get Started",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // SIGN IN BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 46,

                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,MaterialPageRoute(builder: (context)=>LoginScreen())
                             
                            );
                          },

                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,

                            side: const BorderSide(
                              color: Colors.white38,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),

                          child: const Text(
                            "Already have an account? Sign In",
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // FOOTER
                      const Text(
                        "AI POWERED JEWELLERY MANAGEMENT",
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 9,
                          letterSpacing: 1.2,
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// FEATURE ITEM WIDGET

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Container(
          height: 45,
          width: 45,

          decoration: BoxDecoration(
            color: const Color(0xFF263B65),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Icon(
            icon,
            color: const Color(0xFF8DB2FF),
            size: 22,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          title,
          textAlign: TextAlign.center,

          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}
