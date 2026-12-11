
import 'dart:async';

import 'package:flutter/material.dart';

class AIProcessingScreen extends StatefulWidget {
  final String imagePath;

  const AIProcessingScreen({
    super.key,
    required this.imagePath,
  });

  @override
  State<AIProcessingScreen> createState() =>
      _AIProcessingScreenState();
}

class _AIProcessingScreenState extends State<AIProcessingScreen>
    with SingleTickerProviderStateMixin {

  double progress = 0.68;

  Timer? analysisTimer;

  late AnimationController scanController;

  bool metalCompleted = true;
  bool gemstoneRunning = true;
  bool valuationCompleted = false;

  bool isCancelled = false;

  final Color primaryBlue = const Color(0xFF003FAD);

  // Network jewellery image
  final String jewelleryImage =
      "https://images.unsplash.com/photo-1611652022419-a9419f74343d";

  @override
  void initState() {
    super.initState();

    scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    startAnalysis();
  }

  // Simulated AI Analysis
  void startAnalysis() {
    analysisTimer = Timer.periodic(
      const Duration(milliseconds: 150),
      (timer) {

        if (!mounted || isCancelled) {
          timer.cancel();
          return;
        }

        setState(() {

          if (progress < 1.0) {
            progress += 0.01;
          }

          if (progress >= 0.75) {
            metalCompleted = true;
            gemstoneRunning = false;
          }

          if (progress >= 0.85) {
            gemstoneRunning = false;
            valuationCompleted = true;
          }

          if (progress >= 1.0) {
            progress = 1.0;
            timer.cancel();

            Future.delayed(
              const Duration(milliseconds: 500),
              () {
                if (mounted && !isCancelled) {
                  Navigator.pop(
                    context,
                    {
                      "success": true,
                      "imagePath": widget.imagePath,
                    },
                  );
                }
              },
            );
          }
        });
      },
    );
  }

  // Cancel Analysis
  void cancelAnalysis() {

    analysisTimer?.cancel();

    setState(() {
      isCancelled = true;
    });

    Navigator.pop(context, {
      "success": false,
      "cancelled": true,
    });
  }

  @override
  Widget build(BuildContext context) {

    int percentage = (progress * 100).round();

    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,

        title: const Text(
          "AI Identification Processing",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(17, 2, 17, 5),
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: const Color(0xFFF9F8FD),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: const Color(0xFF7770E8),
              width: 2,
            ),
          ),

          child: Column(
            children: [

              // Main Analysis Card
              Container(
                padding: const EdgeInsets.all(2),

                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFB7B2ED),
                    style: BorderStyle.solid,
                  ),
                ),

                child: Column(
                  children: [

                    // Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),

                      color: Colors.white,

                      child: Row(
                        children: [

                          Container(
                            height: 28,
                            width: 28,

                            decoration: BoxDecoration(
                              color: primaryBlue,
                              borderRadius:
                                  BorderRadius.circular(5),
                            ),

                            child: const Icon(
                              Icons.diamond,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),

                          const SizedBox(width: 7),

                          const Expanded(
                            child: Text(
                              "Analyzing Piece",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 5,
                            ),

                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F1FA),
                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                              borderRadius:
                                  BorderRadius.circular(3),
                            ),

                            child: Text(
                              "$percentage%",
                              style: const TextStyle(
                                fontSize: 9,
                                color: Color(0xFF003FAD),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Jewellery Image and Scan Animation
                    SizedBox(
                      height: 280,
                      width: double.infinity,

                      child: Stack(
                        fit: StackFit.expand,
                        children: [

                          // Network Image
                          Image.network(
                            jewelleryImage,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 280,

                            loadingBuilder: (
                              context,
                              child,
                              loadingProgress,
                            ) {
                              if (loadingProgress == null) {
                                return child;
                              }

                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },

                            errorBuilder: (
                              context,
                              error,
                              stackTrace,
                            ) {
                              return const ColoredBox(
                                color: Color(0xFFDCE2E5),
                                child: Icon(
                                  Icons.diamond,
                                  size: 65,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),

                          // Scanning Line
                          AnimatedBuilder(
                            animation: scanController,

                            builder: (context, child) {

                              return Positioned(
                                top: scanController.value * 250,
                                left: 0,
                                right: 0,

                                child: Container(
                                  height: 1.5,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF244EB7),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.blue
                                            .withValues(alpha: 0.5),
                                        blurRadius: 5,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),

                          // Model Information
                          Positioned(
                            bottom: 9,
                            left: 8,
                            right: 8,

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 9,
                              ),

                              color: Colors.white.withValues(
                                alpha: 0.95,
                              ),

                              child: Row(
                                children: [

                                  const Expanded(
                                    child: Text(
                                      "MODEL · CARAT-V4.2",
                                      style: TextStyle(
                                        fontSize: 8,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),

                                  Text(
                                    percentage >= 100
                                        ? "Analysis complete"
                                        : "Scanning facets...",
                                    style: const TextStyle(
                                      fontSize: 8,
                                      color: Color(0xFF003FAD),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Progress and Detection Status
                    Container(
                      padding: const EdgeInsets.all(10),

                      color: Colors.white,

                      child: Column(
                        children: [

                          // Progress Bar
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),

                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 6,
                              backgroundColor:
                                  const Color(0xFFE9E8F0),
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(
                                primaryBlue,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Metal Detection
                          statusRow(
                            icon: metalCompleted
                                ? Icons.check_circle_outline
                                : Icons.circle_outlined,
                            title: "Metal & hallmark detection",
                            value: "18K AU",
                            completed: metalCompleted,
                          ),

                          const SizedBox(height: 9),

                          // Gemstone Detection
                          statusRow(
                            icon: gemstoneRunning
                                ? Icons.sync
                                : Icons.check_circle_outline,
                            title: "Gemstone cut & hue matching",
                            value: gemstoneRunning
                                ? "RUNNING"
                                : "COMPLETED",
                            completed: !gemstoneRunning,
                          ),

                          const SizedBox(height: 9),

                          // Valuation
                          statusRow(
                            icon: valuationCompleted
                                ? Icons.check_circle_outline
                                : Icons.circle_outlined,
                            title: "Estimated valuation range",
                            value: valuationCompleted
                                ? "COMPLETED"
                                : "QUEUED",
                            completed: valuationCompleted,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                height: 42,

                child: OutlinedButton(
                  onPressed: cancelAnalysis,

                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black87,
                    backgroundColor: Colors.white,

                    side: BorderSide(
                      color: Colors.grey.shade400,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  child: const Text(
                    "Cancel Analysis",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Status Row
  Widget statusRow({
    required IconData icon,
    required String title,
    required String value,
    required bool completed,
  }) {

    return Row(
      children: [

        Icon(
          icon,
          size: 13,
          color: completed
              ? const Color(0xFF003FAD)
              : Colors.black54,
        ),

        const SizedBox(width: 6),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 9,
              color: Colors.black87,
            ),
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: 8,
            color: completed
                ? const Color(0xFF234E8D)
                : Colors.black54,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    analysisTimer?.cancel();
    scanController.dispose();
    super.dispose();
  }
}
