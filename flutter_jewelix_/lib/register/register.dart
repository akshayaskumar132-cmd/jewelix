
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/email%20verification/email_verification.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  final nameController = TextEditingController();
  final businessController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;
  bool agreeTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "User Registration",
          style: TextStyle(fontSize: 15),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(10, 5, 10, 0),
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
                            height: 27,
                            width: 27,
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
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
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

                      const SizedBox(height: 18),

                      // Heading
                      const Text(
                        "Create Vault Account",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF171B2B),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Set up your dealer profile to scan hallmarks and "
                        "catalog pieces.",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Registration Form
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

                            // Full Name
                            const Text(
                              "Full name",
                              style: TextStyle(fontSize: 10),
                            ),

                            const SizedBox(height: 5),

                            TextField(
                              controller: nameController,
                              decoration: inputDecoration(
                                "Elena Vance",
                                Icons.person_outline,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Business Name
                            const Text(
                              "Business or vault name",
                              style: TextStyle(fontSize: 10),
                            ),

                            const SizedBox(height: 5),

                            TextField(
                              controller: businessController,
                              decoration: inputDecoration(
                                "Vance Estate & Fine Jewellery",
                                Icons.store_outlined,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Email
                            const Text(
                              "Work email",
                              style: TextStyle(fontSize: 10),
                            ),

                            const SizedBox(height: 5),

                            TextField(
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: inputDecoration(
                                "elena@vance-estate.co.uk",
                                Icons.mail_outline,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Password
                            const Text(
                              "Password",
                              style: TextStyle(fontSize: 10),
                            ),

                            const SizedBox(height: 5),

                            TextField(
                              controller: passwordController,
                              obscureText: obscurePassword,

                              decoration: InputDecoration(
                                hintText: "Create a password",
                                hintStyle: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),

                                prefixIcon: const Icon(
                                  Icons.lock_outline,
                                  size: 15,
                                ),

                                suffixIcon: IconButton(
                                  icon: Icon(
                                    obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 16,
                                  ),

                                  onPressed: () {
                                    setState(() {
                                      obscurePassword =
                                          !obscurePassword;
                                    });
                                  },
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

                            const SizedBox(height: 4),

                            const Text(
                              "At least 8 characters with one number",
                              style: TextStyle(
                                fontSize: 9,
                                color: Colors.black87,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Terms and Conditions
                            Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                SizedBox(
                                  height: 18,
                                  width: 20,
                                  child: Checkbox(
                                    value: agreeTerms,
                                    activeColor:
                                        const Color(0xFF003FAD),

                                    onChanged: (value) {
                                      setState(() {
                                        agreeTerms = value ?? false;
                                      });
                                    },
                                  ),
                                ),

                                const SizedBox(width: 5),

                                const Expanded(
                                  child: Text(
                                    "I agree to the CaratLens Terms of "
                                    "Service and Vault Privacy Policy.",
                                    style: TextStyle(fontSize: 9),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            // Create Account Button
                            SizedBox(
                              height: 35,
                              width: double.infinity,

                              child: ElevatedButton(
                                onPressed: () {

                                  if (nameController.text.isEmpty ||
                                      businessController.text.isEmpty ||
                                      emailController.text.isEmpty ||
                                      passwordController.text.isEmpty) {

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Please fill all fields",
                                        ),
                                      ),
                                    );

                                  } else if (passwordController.text.length < 8 ||
                                      !RegExp(r'\d').hasMatch(
                                          passwordController.text)) {

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Password must have 8 characters and one number",
                                        ),
                                      ),
                                    );

                                  } else if (!agreeTerms) {

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Please accept Terms and Conditions",
                                        ),
                                      ),
                                    );

                                  } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const EmailVerificationScreen(),
                                      ),
                                    );
                                  }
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
                                  "Create Vault Account",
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
                    ],
                  ),
                ),
              ),

              // Bottom Sign In
              Container(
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
                            text: "Already have an account? ",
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

  // Common TextField Decoration
  InputDecoration inputDecoration(
      String hint, IconData icon) {

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 10,
        color: Colors.grey,
      ),

      prefixIcon: Icon(
        icon,
        size: 15,
      ),

      contentPadding: const EdgeInsets.symmetric(
        vertical: 12,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    businessController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
