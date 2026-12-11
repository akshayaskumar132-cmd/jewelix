
import 'dart:io';
import 'package:flutter/material.dart';

class IdentificationResultScreen extends StatelessWidget {
  final String? imagePath;

  const IdentificationResultScreen({
    super.key,
    this.imagePath,
  });

  final Color primaryBlue = const Color(0xFF003FAD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "Identification Result",
          style: TextStyle(fontSize: 15),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(12, 2, 12, 5),
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: const Color(0xFFF9F8FD),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Column(
            children: [

              // Header
              Row(
                children: [

                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 18,
                    ),
                  ),

                  const Expanded(
                    child: Text(
                      "Identification Result",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F1FA),
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: const Text(
                      "98% MATCH",
                      style: TextStyle(
                        fontSize: 8,
                        color: Color(0xFF003FAD),
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ],
              ),

              const Divider(height: 10),

              const SizedBox(height: 5),

              // Jewellery Identification Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),

                child: Row(
                  children: [

                    // Jewellery Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),

                      child: Container(
                        height: 64,
                        width: 64,
                        color: const Color(0xFFE2E6E8),

                        child: imagePath != null && imagePath!.isNotEmpty
                            ? (imagePath!.startsWith('http')
                                ? Image.network(
                                    imagePath!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => const Icon(
                                      Icons.diamond,
                                      size: 35,
                                      color: Color(0xFF65758B),
                                    ),
                                  )
                                : Image.file(
                                    File(imagePath!),
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => const Icon(
                                      Icons.diamond,
                                      size: 35,
                                      color: Color(0xFF65758B),
                                    ),
                                  ))
                            : const Icon(
                                Icons.diamond,
                                size: 35,
                                color: Color(0xFF65758B),
                              ),
                      ),
                    ),

                    const SizedBox(width: 9),

                    // Jewellery Details
                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          Text(
                            "ESTATE RING · c. 1965",
                            style: TextStyle(
                              fontSize: 9,
                              color: Color(0xFF827448),
                              letterSpacing: 0.5,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            "18k Ceylon Sapphire & Diamond Cluster",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "Est. £4,600 – £5,100",
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF003FAD),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // AI Appraisal Breakdown
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(
                      "AI Appraisal Breakdown",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 9),

                    // First Row
                    Row(
                      children: [

                        Expanded(
                          child: appraisalBox(
                            "Metal & Purity",
                            "18K GOLD (AU-750)",
                          ),
                        ),

                        const SizedBox(width: 7),

                        Expanded(
                          child: appraisalBox(
                            "Primary Stone",
                            "SAPPHIRE · 1.60 CT",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 7),

                    // Second Row
                    Row(
                      children: [

                        Expanded(
                          child: appraisalBox(
                            "Accent Stones",
                            "12 DIAMONDS · 0.50 CT",
                          ),
                        ),

                        const SizedBox(width: 7),

                        Expanded(
                          child: appraisalBox(
                            "Hallmark",
                            "LONDON · 1965",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Spacer(),

              const Divider(),

              const SizedBox(height: 5),

              // Bottom Buttons
              Row(
                children: [

                  // Scan Another
                  Expanded(
                    child: SizedBox(
                      height: 39,

                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.popUntil(
                            context,
                            (route) => route.isFirst,
                          );
                        },

                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black87,
                          backgroundColor: Colors.white,

                          side: BorderSide(
                            color: Colors.grey.shade300,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(4),
                          ),
                        ),

                        child: const Text(
                          "Scan Another",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 6),

                  // Save to Vault
                  Expanded(
                    child: SizedBox(
                      height: 39,

                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Jewellery saved to Vault!",
                              ),
                            ),
                          );
                          Navigator.popUntil(
                            context,
                            (route) => route.isFirst,
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(4),
                          ),
                        ),

                        child: const Text(
                          "Save to Vault",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Appraisal Information Box
  Widget appraisalBox(
    String title,
    String value,
  ) {
    return Container(
      height: 43,
      padding: const EdgeInsets.all(7),

      decoration: BoxDecoration(
        color: const Color(0xFFF3F2FA),
        border: Border.all(
          color: const Color(0xFFE1DFEA),
        ),
        borderRadius: BorderRadius.circular(3),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 8,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 8,
              color: Colors.black87,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}
