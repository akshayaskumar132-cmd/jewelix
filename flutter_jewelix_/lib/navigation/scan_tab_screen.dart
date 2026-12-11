import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/navigation/scan_flow.dart';
import 'package:flutter_jewelix_/profile%20management/profile_management.dart';

/// Scan tab content displayed inside the main bottom navigation bar.
class ScanTabScreen extends StatelessWidget {
  final ValueChanged<int>? onTabSelected;

  const ScanTabScreen({
    super.key,
    this.onTabSelected,
  });

  static const Color primaryBlue = Color(0xFF003FAD);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 2, 12, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F8FD),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  height: 29,
                  width: 29,
                  decoration: BoxDecoration(
                    color: primaryBlue,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Icon(
                    Icons.diamond,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CaratLens',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        'VANCE ESTATE · CL-0482',
                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.black54,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProfileScreen(),
                      ),
                    );
                  },
                  child: const CircleAvatar(
                    radius: 14,
                    backgroundColor: Color(0xFFF0EFF7),
                    child: Text(
                      'EV',
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: primaryBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'AI HALLMARK & GEM ID',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 9,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.center_focus_strong,
                        color: Colors.white,
                        size: 18,
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Scan & Appraise Jewellery',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Capture a piece with macro loupe or upload photos from your gallery for instant hallmark, gemstone, and valuation analysis.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _actionTile(
              icon: Icons.camera_alt_outlined,
              title: 'Scan with Macro Camera',
              subtitle: 'Full piece, hallmark, or gemstone mode',
              badge: 'LIVE',
              onTap: () => ScanFlow.startCameraScan(context),
            ),
            const SizedBox(height: 8),
            _actionTile(
              icon: Icons.photo_library_outlined,
              title: 'Upload from Gallery',
              subtitle: 'Import JPG, PNG, or HEIC images',
              badge: 'FILES',
              onTap: () => ScanFlow.startGalleryUpload(context),
            ),
            const SizedBox(height: 8),
            _actionTile(
              icon: Icons.auto_awesome_outlined,
              title: 'Preview & Sample Appraisal',
              subtitle: 'Run preview, AI scan, and result pipeline',
              badge: 'DEMO',
              onTap: () => ScanFlow.startFromImage(
                context,
                ScanFlow.sampleJewelleryUrl,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F1FC),
                border: Border.all(color: const Color(0xFFE0DCEC)),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 16,
                    color: primaryBlue,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tip: Use 2.0x macro zoom with torch enabled when capturing assay marks.',
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String badge,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          children: [
            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F1FA),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, color: primaryBlue, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 9,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F1FA),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Text(
                badge,
                style: const TextStyle(
                  fontSize: 8,
                  color: primaryBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, size: 17, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
