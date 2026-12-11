
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_jewelix_/navigation/main_navigation_screen.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState
    extends State<EmailVerificationScreen> {

  final List<TextEditingController> otpControllers =
      List.generate(6, (index) => TextEditingController());

  final List<FocusNode> focusNodes =
      List.generate(6, (index) => FocusNode());

  String email = "elena@vance-estate.co.uk";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "Email Verification",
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
                            Icon(Icons.arrow_back, size: 12),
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
                        "Verify Your Email",
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF171B2B),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Enter the 6-digit code sent to",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                      ),

                      Text(
                        email,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // OTP Form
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
                              "Verification code",
                              style: TextStyle(fontSize: 10),
                            ),

                            const SizedBox(height: 8),

                            // Six OTP Boxes
                            Row(
                              children: List.generate(6, (index) {

                                return Expanded(
                                  child: Container(
                                    height: 35,
                                    margin: const EdgeInsets.only(
                                      right: 4,
                                    ),

                                    child: TextField(
                                      controller:
                                          otpControllers[index],

                                      focusNode: focusNodes[index],

                                      textAlign: TextAlign.center,

                                      keyboardType:
                                          TextInputType.number,

                                      maxLength: 1,

                                      inputFormatters: [
                                        FilteringTextInputFormatter
                                            .digitsOnly,
                                      ],

                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),

                                      decoration: InputDecoration(
                                        counterText: "",
                                        contentPadding:
                                            EdgeInsets.zero,

                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),

                                      onChanged: (value) {

                                        if (value.isNotEmpty &&
                                            index < 5) {
                                          focusNodes[index + 1]
                                              .requestFocus();
                                        }

                                        if (value.isEmpty &&
                                            index > 0) {
                                          focusNodes[index - 1]
                                              .requestFocus();
                                        }
                                      },
                                    ),
                                  ),
                                );
                              }),
                            ),

                            const SizedBox(height: 9),

                            // Verify Button
                            SizedBox(
                              width: double.infinity,
                              height: 34,

                              child: ElevatedButton(
                                onPressed: () {

                                  String otp = otpControllers
                                      .map((e) => e.text)
                                      .join();

                                  if (otp.length != 6) {

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Please enter the 6-digit code",
                                        ),
                                      ),
                                    );

                                  } else {
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const MainNavigationScreen(),
                                      ),
                                      (route) => false,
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
                                  "Verify Email Address",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 9),

                            // Resend and Change Email
                            Row(
                              children: [

                                GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Resend code requested",
                                        ),
                                      ),
                                    );
                                  },

                                  child: const Text(
                                    "Resend code",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Color(0xFF003FAD),
                                    ),
                                  ),
                                ),

                                const Spacer(),

                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {

                                        final controller =
                                            TextEditingController(
                                                text: email);

                                        return AlertDialog(
                                          title: const Text(
                                            "Change Email",
                                          ),
                                          content: TextField(
                                            controller: controller,
                                            keyboardType:
                                                TextInputType.emailAddress,
                                            decoration:
                                                const InputDecoration(
                                              hintText: "Enter new email",
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                                controller.dispose();
                                              },
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                if (controller.text
                                                    .contains("@")) {
                                                  setState(() {
                                                    email =
                                                        controller.text;
                                                  });
                                                }
                                                controller.dispose();
                                                Navigator.pop(context);
                                              },
                                              child: const Text("Update"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },

                                  child: const Text(
                                    "Change email",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ),
                              ],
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
                          children: [

                            Icon(
                              Icons.mark_email_read_outlined,
                              size: 14,
                              color: Color(0xFFB58A40),
                            ),

                            SizedBox(width: 7),

                            Expanded(
                              child: Text(
                                "Verified accounts unlock AI\n"
                                "hallmark exports and vault sync.",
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

              // Bottom Contact Support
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Contact support selected",
                          ),
                        ),
                      );
                    },

                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),

                        children: [
                          TextSpan(
                            text: "Did not receive the email? ",
                          ),

                          TextSpan(
                            text: "Contact support",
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
    for (var controller in otpControllers) {
      controller.dispose();
    }

    for (var node in focusNodes) {
      node.dispose();
    }

    super.dispose();
  }
}
