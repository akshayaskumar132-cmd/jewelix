
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/logout/logout.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  final nameController =
      TextEditingController(text: "Elena Vance");

  final businessController =
      TextEditingController(text: "Vance Estate & Fine Jewellery");

  final emailController =
      TextEditingController(text: "elena@vance-estate.co.uk");

  final phoneController =
      TextEditingController(text: "+44 20 7946 0821");

  bool biometricEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "User Profile Management",
          style: TextStyle(fontSize: 15),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 5, 16, 0),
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
                    children: [

                      // Profile Header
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
                              "Profile & Account",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                              borderRadius:
                                  BorderRadius.circular(4),
                            ),
                            child: const Text(
                              "CL-0482",
                              style: TextStyle(fontSize: 9),
                            ),
                          ),
                        ],
                      ),

                      const Divider(),

                      const SizedBox(height: 8),

                      // User Information Card
                      Container(
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                          borderRadius:
                              BorderRadius.circular(7),
                        ),

                        child: Row(
                          children: [

                            Container(
                              height: 34,
                              width: 34,
                              decoration: const BoxDecoration(
                                color: Color(0xFF003FAD),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Text(
                                  "EV",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 9),

                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Elena Vance",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 3),
                                  Text(
                                    "Vance Estate & Fine Jewellery",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5F5F5),
                                borderRadius:
                                    BorderRadius.circular(4),
                              ),
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.verified_outlined,
                                    size: 10,
                                    color: Colors.brown,
                                  ),
                                  SizedBox(width: 3),
                                  Text(
                                    "Verified",
                                    style: TextStyle(fontSize: 9),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 11),

                      // Dealer Details Card
                      Container(
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                          borderRadius:
                              BorderRadius.circular(7),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            const Text(
                              "Dealer details",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Full Name
                            buildLabel("Full name"),

                            buildTextField(
                              nameController,
                              Icons.person_outline,
                            ),

                            const SizedBox(height: 9),

                            // Business Name
                            buildLabel("Business or vault name"),

                            buildTextField(
                              businessController,
                              Icons.store_outlined,
                            ),

                            const SizedBox(height: 9),

                            // Email
                            buildLabel("Work email"),

                            buildTextField(
                              emailController,
                              Icons.mail_outline,
                              keyboardType:
                                  TextInputType.emailAddress,
                            ),

                            const SizedBox(height: 9),

                            // Phone
                            buildLabel("Phone"),

                            buildTextField(
                              phoneController,
                              Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                            ),

                            const SizedBox(height: 9),

                            // Save Button
                            SizedBox(
                              height: 34,
                              width: double.infinity,

                              child: ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Profile changes saved",
                                      ),
                                    ),
                                  );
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
                                  "Save Profile Changes",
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

                      // Change Password
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                          borderRadius:
                              BorderRadius.circular(6),
                        ),

                        child: ListTile(
                          dense: true,
                          leading: const Icon(
                            Icons.key_outlined,
                            size: 15,
                          ),

                          title: const Text(
                            "Change password",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: const Text(
                            "Last updated 42 days ago",
                            style: TextStyle(fontSize: 9),
                          ),

                          trailing: const Icon(
                            Icons.chevron_right,
                            size: 17,
                          ),

                          onTap: () {
                            showChangePasswordDialog(context);
                          },
                        ),
                      ),

                      // Biometric Unlock
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                          borderRadius:
                              BorderRadius.circular(6),
                        ),

                        child: ListTile(
                          dense: true,

                          leading: const Icon(
                            Icons.fingerprint,
                            size: 16,
                          ),

                          title: const Text(
                            "Biometric unlock",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: const Text(
                            "Require Face ID or Touch ID",
                            style: TextStyle(fontSize: 9),
                          ),

                          trailing: Checkbox(
                            value: biometricEnabled,
                            activeColor:
                                const Color(0xFF003FAD),

                            onChanged: (value) {
                              setState(() {
                                biometricEnabled = value ?? false;
                              });
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Logout Button
                      SizedBox(
                        width: double.infinity,
                        height: 36,

                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LogoutScreen(),
                              ),
                            );
                          },

                          icon: const Icon(
                            Icons.logout,
                            size: 14,
                            color: Colors.red,
                          ),

                          label: const Text(
                            "Log out of Vault",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(0xFFD66B73),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Label Widget
  Widget buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        label,
        style: const TextStyle(fontSize: 9),
      ),
    );
  }

  // TextField Widget
  Widget buildTextField(
    TextEditingController controller,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return SizedBox(
      height: 35,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,

        style: const TextStyle(fontSize: 10),

        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            size: 14,
          ),

          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  // Change Password Dialog
  void showChangePasswordDialog(BuildContext context) {

    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Change Password"),

          content: TextField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              hintText: "Enter new password",
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                passwordController.dispose();
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                passwordController.dispose();
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  // Logout Confirmation
  void showLogoutDialog(BuildContext context) {

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Log out"),

          content: const Text(
            "Are you sure you want to log out of Vault?",
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text(
                "Log out",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    businessController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
