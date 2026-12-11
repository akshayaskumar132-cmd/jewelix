
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/email%20verification/email_verification.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "Forgot Password",
          style: TextStyle(fontSize: 15),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(14, 5, 14, 0),
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: const Color(0xFFF9F8FD),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Column(
            children: [

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const SizedBox(height: 8),

                      // Logo and App Name
                      Row(
                        children: [

                          Container(
                            height: 26,
                            width: 26,
                            decoration: BoxDecoration(
                              color: const Color(0xFF003FAD),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Icon(
                              Icons.diamond,
                              color: Colors.white,
                              size: 17,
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
                              "v4.2",
                              style: TextStyle(fontSize: 9),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Back to Sign In
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Row(
                          children: [
                            Icon(
                              Icons.arrow_back,
                              size: 12,
                            ),
                            SizedBox(width: 4),
                            Text(
                              "Back to sign in",
                              style: TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Heading
                      const Text(
                        "Reset Password",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF171B2B),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Enter your registered work email and we will "
                        "send a 6-digit recovery code.",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Email Form
                      Container(
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(7),
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            const Text(
                              "Work email",
                              style: TextStyle(fontSize: 10),
                            ),

                            const SizedBox(height: 6),

                            TextField(
                              controller: emailController,
                              keyboardType:
                                  TextInputType.emailAddress,

                              decoration: InputDecoration(
                                hintText: "elena@vance-estate.co.uk",
                                hintStyle: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),

                                prefixIcon: const Icon(
                                  Icons.mail_outline,
                                  size: 15,
                                ),

                                contentPadding:
                                    const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),

                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.circular(5),
                                ),
                              ),
                            ),

                            const SizedBox(height: 9),

                            // Send Reset Code Button
                            SizedBox(
                              width: double.infinity,
                              height: 34,

                              child: ElevatedButton(
                                onPressed: () {

                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>EmailVerificationScreen()));
                                },

                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF003FAD),
                                  foregroundColor: Colors.white,

                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(4),
                                  ),
                                ),

                                child: const Text(
                                  "Send Reset Code",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Security Information
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(9),

                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F0FC),
                          border: Border.all(
                            color: const Color(0xFFE0DCEC),
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),

                        child: const Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Icon(
                              Icons.verified_user_outlined,
                              size: 14,
                              color: Color(0xFFB58A40),
                            ),

                            SizedBox(width: 7),

                            Expanded(
                              child: Text(
                                "Recovery codes expire after\n"
                                "15 minutes for vault security.",
                                style: TextStyle(
                                  fontSize: 9,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Sign In
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),

                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Color(0xFFE0DFE5),
                    ),
                  ),
                ),

                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),

                        children: [
                          TextSpan(
                            text: "Remembered your password? ",
                          ),

                          TextSpan(
                            text: "Sign in",
                            style: TextStyle(
                              color: Color(0xFF003FAD),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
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

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
