
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/login/login.dart';

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "Logout",
          style: TextStyle(fontSize: 15),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(15, 5, 15, 0),
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: const Color(0xFFF9F8FD),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Column(
            children: [

              // Logo and App Name
              Row(
                children: [

                  Container(
                    height: 27,
                    width: 27,

                    decoration: BoxDecoration(
                      color: const Color(0xFF003FAD),
                      borderRadius: BorderRadius.circular(5),
                    ),

                    child: const Icon(
                      Icons.diamond,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),

                  const SizedBox(width: 7),

                  const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CaratLens",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "ASSAY VAULT",
                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.grey,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Container(
                    padding: const EdgeInsets.all(5),

                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: const Text(
                      "CL-0482",
                      style: TextStyle(fontSize: 9),
                    ),
                  ),
                ],
              ),

              // Logout Confirmation Card
              Expanded(
                child: Center(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(7),
                    ),

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        // Logout Icon
                        Container(
                          height: 34,
                          width: 34,

                          decoration: BoxDecoration(
                            color: const Color(0xFFFCE3E3),
                            borderRadius:
                                BorderRadius.circular(4),
                          ),

                          child: const Icon(
                            Icons.logout,
                            color: Color(0xFFB91C1C),
                            size: 20,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Heading
                        const Text(
                          "Log out of Vault?",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF171B2B),
                          ),
                        ),

                        const SizedBox(height: 5),

                        // Description
                        const Text(
                          "You will need to sign in again with your "
                          "work email or biometrics to access "
                          "Vance Estate & Fine Jewellery.",

                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black54,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 9),

                        // Sync Information
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(9),

                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F0FC),
                            border: Border.all(
                              color: const Color(0xFFE0DCEC),
                            ),
                            borderRadius:
                                BorderRadius.circular(4),
                          ),

                          child: const Row(
                            children: [

                              Icon(
                                Icons.cloud_done_outlined,
                                size: 14,
                                color: Color(0xFF003FAD),
                              ),

                              SizedBox(width: 6),

                              Expanded(
                                child: Text(
                                  "All 142 pieces synced — no "
                                  "unsaved appraisals",

                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Logout Button
                        SizedBox(
                          width: double.infinity,
                          height: 34,

                          child: ElevatedButton(
                            onPressed: () {

                              showDialog(
                                context: context,

                                builder: (dialogContext) {
                                  return AlertDialog(
                                    title: const Text(
                                      "Confirm Logout",
                                    ),

                                    content: const Text(
                                      "Are you sure you want to "
                                      "log out of CaratLens?",
                                    ),

                                    actions: [

                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(dialogContext);
                                        },
                                        child: const Text("Cancel"),
                                      ),

                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(dialogContext);
                                          Navigator.pushAndRemoveUntil(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const LoginScreen(),
                                            ),
                                            (route) => false,
                                          );
                                        },
                                        child: const Text(
                                          "Log out",
                                          style: TextStyle(
                                            color: Colors.red,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFFBE1717),
                              foregroundColor: Colors.white,

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(4),
                              ),
                            ),

                            child: const Text(
                              "Log out",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Stay Signed In Button
                        SizedBox(
                          width: double.infinity,
                          height: 34,

                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },

                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black87,

                              side: BorderSide(
                                color: Colors.grey.shade300,
                              ),

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(4),
                              ),
                            ),

                            child: const Text(
                              "Stay signed in",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom Session Information
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),

                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Color(0xFFE0DFE5),
                    ),
                  ),
                ),

                child: const Center(
                  child: Text(
                    "SESSION  ·  ELENA@VANCE-ESTATE.CO.UK",
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.black54,
                      letterSpacing: 0.5,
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
}
