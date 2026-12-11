
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';

class ImagePreviewScreen extends StatefulWidget {
  final String? imagePath;

  const ImagePreviewScreen({
    super.key,
    this.imagePath,
  });

  @override
  State<ImagePreviewScreen> createState() =>
      _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends State<ImagePreviewScreen> {

  final String imageUrl =
      'https://lh3.googleusercontent.com/rd-aida/ALJJyrAt0eM2rS2shUrhG5svUFSCI143uvF2vhQ4vtsESk9YzB2GJSbqkY0fwEHePay85PvDj4fUXByHZqlBK2GsaMw_x9d0v7SRDsH0TCqnIwgvoYOhARYTcJoV9l9Xnb_d6CSBa4T0eDRf8vJXZmljx85kmQ8WET4oiTe2hn1__1sIdWhkmlzxokgK87rmhEiQuN-MUIuY23dYsM8PytqTjlRlggqYdO4xV1Y7WKn6E19oGAlanhaciIAWe7EquD-BD2UgqAWqPfTbo8MEf38laBCvreGISDOicdtAlewKy5-vP2Vu00crhusQVot3NXNqyMPyd13gjGh2IdGClw_g3rtzi8mAk8lNmklFMCKmnrKvOkPa5XiIG2jT2HGOV7iUSEa0mwMiUbBB7tzEq4Raht3dFOQfd9shC9_8owh1Wc81KueLhfmRGggmu-_G-He1GUCwFyKw6iQamOPrRCH7bDBKI1H651yZq5qKx7alVXExKpwJfTb1gqr_lycrz73Op8AbP-LVlrBlG9dqRrvXMHy_jjZyFv67kvL_9KTw1cXrG5JrFOqYkxRKtYWVWn5wrzs3Kdo4Qu0srdLwOQWjIcc7PyGGLXpX7o4Qoxc4xSfs6LSYrU02dBwv6eskTccy6rqNykc0b7xhchanwuTe1jMJziT4EuGommCGzapBewlNZZBzq0Ht3LD3iq4ioLtLw3TZrYvm0PFm2l5RVKXT-fYAEuoBF6bQxbVFDqPIGDP_GB7JX4OIUcQUI5jJRAJl1kri1xedlc6Rb5D6lVOtPcSP5McDM-ikRAEmZEow7LLv24T7z4FSTH9CUVF3wZEGRvjOhLkOKpnJaCnBjSyqegXWZVqnqsAXbkJUV0qTAJK0-Yvdb6A1ruxSJQOaNx3gUIDpQOBwvcdUIYM1C-4ee-_mrW7o-uRaGGplI7FpLGMOgbz-1-dvee6g6W1PAa5r5vOhCUobfywj3X-4VFeraEoBh9ZiJQlUMyLpynaYycL-bJdC8KgIfERkt8_Yk-ZWkwBqdydLM9Z9AJjreado2b-UpgsELPGRpWZfbC0uwVoPzb19Ok19DkCaCwSKkVW_p1biDaqsDxbXwfIFbpOmObGM-Oyg0PR3b62IapnPZspNEbjSrKp6jpgHD99Yfg2YZUDn0Dqs9FPSotc4CkgHtvOxrr8TgxXXNTh2bXsVrPf5bZnbA-yVUu2h-F1y9bzNpjELXydG4oYxbiE1qgBf4MyIn6djNMbquCDEECDV8a46XMCAZrJl8XlZBenhbWimb_HmynL-fFjTNCxMIDmYIyZF_5UCRN7VHyZCmY31Yz1Abrf7BLR6IDvpaywnZbjqbQWUBRk_OYroUzC7nsHbYb2uyAHUemkJjjqzHvsHucLzGDaxxleCWPbzU9Pb--W1C1rPSY_wwLCsTRbi67pYD_rvzlCuDnzyd7SNuXEVEVWPo-7sjn2fBEb6dDL7O8wOiKoVDtd1xRGl6QO2lS4vf6wcwqW6Zhx4spGzMfa71fbjBYd3vVqre8fMmJOQxv0j5NhUwnvO7r1IC-Q4cTZ_W27bgBjkbXV11TEvyCSvg1w6MhUZlJpL9YOLCUo-mgieajeRqJ7Obv92S-OfdwRMERYJ2jvmehSLjwxZcOrPe2Dmae08YBtcNVa0eYsAU6TNzIrKb7MKY4G9d4QaalG6ximJX8gXK_ybRDGhRsg1mNT01EA9Ch3FByq2cRjJ5RNsaaSmtupTNl1rppJ7BerHwXOyxvivEzXedmSCfJkJVPWPKLWMROnfcfJEG44g_vi_tSSs08_ZD3eOBy7hEP1QjOWJrBQzb7gMh-f7DUMnmQY=s512';

  final Color blue = const Color(0xFF003FAD);

  int rotation = 0;
  bool enhanced = false;
  bool isCropping = false;

  String currentImageUrl =
      'https://images.unsplash.com/photo-1605100804763-247f67b3557e';

  @override
  void initState() {
    super.initState();
    if (widget.imagePath != null && widget.imagePath!.isNotEmpty) {
      currentImageUrl = widget.imagePath!;
    }
  }

  // Rotate Image
  void rotateImage() {
    setState(() {
      rotation = (rotation + 1) % 4;
    });
  }

  // Enhance Image
  void enhanceImage() {
    setState(() {
      enhanced = !enhanced;
    });
  }

  // Crop Image
  Future<void> cropImage() async {
    if (isCropping) return;

    setState(() => isCropping = true);

    try {
      final cropped = await ImageCropper().cropImage(
        sourcePath: currentImageUrl,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: blue,
            toolbarWidgetColor: Colors.white,
          ),
          IOSUiSettings(
            title: 'Crop Image',
          ),
        ],
      );

      if (cropped != null && mounted) {
        setState(() {
          currentImageUrl = cropped.path;
          rotation = 0;
        });
      }
    } catch (e) {
      debugPrint('Crop error: $e');
    } finally {
      if (mounted) {
        setState(() => isCropping = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FD),

      body: SafeArea(
        child: Column(
          children: [

            // Header
            Container(
              height: 47,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
              ),

              child: Row(
                children: [

                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 19,
                    ),
                  ),

                  const Expanded(
                    child: Text(
                      "Image Preview",
                      style: TextStyle(
                        fontSize: 16,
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
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: const Text(
                      "STEP 2 OF 3",
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Image Preview Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  13, 12, 13, 0,
                ),

                child: Column(
                  children: [

                    // Network Image
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5),

                        child: Container(
                          width: double.infinity,
                          color: const Color(0xFFDCE2E5),

                          child: ColorFiltered(
                            colorFilter: enhanced
                                ? const ColorFilter.matrix([
                                    1.15, 0, 0, 0, 5,
                                    0, 1.15, 0, 0, 5,
                                    0, 0, 1.15, 0, 5,
                                    0, 0, 0, 1, 0,
                                  ])
                                : const ColorFilter.mode(
                                    Colors.transparent,
                                    BlendMode.dst,
                                  ),

                            child: RotatedBox(
                              quarterTurns: rotation,

                              child: currentImageUrl.startsWith('http')
                                  ? Image.network(
                                      currentImageUrl,
                                      fit: BoxFit.contain,
                                      width: double.infinity,
                                      height: double.infinity,

                                      loadingBuilder: (
                                        context,
                                        child,
                                        loadingProgress,
                                      ) {
                                        if (loadingProgress == null) {
                                          return child;
                                        }

                                        return const Center(
                                          child: CircularProgressIndicator(
                                            color: Color(0xFF003FAD),
                                          ),
                                        );
                                      },

                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return const Center(
                                          child: Icon(
                                            Icons.broken_image,
                                            size: 45,
                                            color: Colors.grey,
                                          ),
                                        );
                                      },
                                    )
                                  : Image.file(
                                      File(currentImageUrl),
                                      fit: BoxFit.contain,
                                      width: double.infinity,
                                      height: double.infinity,
                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return const Center(
                                          child: Icon(
                                            Icons.broken_image,
                                            size: 45,
                                            color: Colors.grey,
                                          ),
                                        );
                                      },
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Image Quality Bar
                    Container(
                      height: 34,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(5),
                        ),
                      ),

                      child: Row(
                        children: [

                          const Icon(
                            Icons.check_circle_outline,
                            size: 13,
                            color: Color(0xFF003FAD),
                          ),

                          const SizedBox(width: 5),

                          const Expanded(
                            child: Text(
                              "Sharp focus · Lighting optimal",
                              style: TextStyle(fontSize: 9),
                            ),
                          ),

                          const Text(
                            "3024×3024",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.black54,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Editing Buttons
                    Row(
                      children: [

                        Expanded(
                          child: editButton(
                            Icons.crop,
                            "Crop",
                            cropImage,
                          ),
                        ),

                        const SizedBox(width: 7),

                        Expanded(
                          child: editButton(
                            Icons.rotate_right,
                            "Rotate",
                            rotateImage,
                          ),
                        ),

                        const SizedBox(width: 7),

                        Expanded(
                          child: editButton(
                            Icons.tune,
                            enhanced ? "Original" : "Enhance",
                            enhanceImage,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Bottom Buttons
            Container(
              padding: const EdgeInsets.fromLTRB(
                13, 8, 13, 9,
              ),

              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Color(0xFFE2E1E8),
                  ),
                ),
              ),

              child: Row(
                children: [

                  // Retake Button
                  Expanded(
                    child: SizedBox(
                      height: 38,

                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context, "retake");
                        },

                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black87,
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.grey.shade300,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),

                        child: const Text(
                          "Retake",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 7),

                  // Identify Piece Button
                  Expanded(
                    child: SizedBox(
                      height: 38,

                      child: ElevatedButton(
                        onPressed: isCropping
                            ? null
                            : () {
                                Navigator.pop(
                                  context,
                                  currentImageUrl,
                                );
                              },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),

                        child: const Text(
                          "Identify Piece",
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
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
    );
  }

  // Edit Button Widget
  Widget editButton(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return SizedBox(
      height: 38,

      child: OutlinedButton.icon(
        onPressed: isCropping ? null : onTap,

        icon: Icon(icon, size: 14),

        label: Text(
          title,
          style: const TextStyle(fontSize: 10),
        ),

        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.black87,
          backgroundColor: Colors.white,
          padding: EdgeInsets.zero,
          side: BorderSide(
            color: Colors.grey.shade300,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
