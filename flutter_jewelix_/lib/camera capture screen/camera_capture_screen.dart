
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';

class CameraCaptureScreen extends StatefulWidget {
  const CameraCaptureScreen({super.key});

  @override
  State<CameraCaptureScreen> createState() =>
      _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends State<CameraCaptureScreen> {

  CameraController? cameraController;

  final ImagePicker picker = ImagePicker();

  bool isCameraReady = false;
  bool flashEnabled = false;

  int selectedMode = 0;
  double zoomLevel = 2.0;

  final Color primaryBlue = const Color(0xFF003FAD);

  final List<String> captureModes = [
    "Full Piece",
    "Hallmark",
    "Gemstone",
  ];

  @override
  void initState() {
    super.initState();
    initializeCamera();
  }

  // Initialize Camera
  Future<void> initializeCamera() async {
    try {
      final cameras = await availableCameras();

      if (cameras.isEmpty) return;

      cameraController = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await cameraController!.initialize();

      await cameraController!.setZoomLevel(zoomLevel);

      if (mounted) {
        setState(() {
          isCameraReady = true;
        });
      }
    } catch (e) {
      debugPrint("Camera Error: $e");
    }
  }

  // Capture Image
  Future<void> captureImage() async {
    if (cameraController == null ||
        !cameraController!.value.isInitialized ||
        cameraController!.value.isTakingPicture) {
      return;
    }

    try {
      final XFile image =
          await cameraController!.takePicture();

      if (!mounted) return;

      Navigator.pop(context, image.path);

    } catch (e) {
      debugPrint("Capture Error: $e");
    }
  }

  // Toggle Flash
  Future<void> toggleFlash() async {
    if (cameraController == null) return;

    try {
      flashEnabled = !flashEnabled;

      await cameraController!.setFlashMode(
        flashEnabled ? FlashMode.torch : FlashMode.off,
      );

      setState(() {});
    } catch (e) {
      debugPrint("Flash Error: $e");
    }
  }

  // Toggle Zoom
  Future<void> toggleZoom() async {
    if (cameraController == null) return;

    zoomLevel = zoomLevel == 2.0 ? 1.0 : 2.0;

    await cameraController!.setZoomLevel(zoomLevel);

    setState(() {});
  }

  // Select Image From Gallery
  Future<void> selectFromGallery() async {
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
      );

      if (image != null && mounted) {
        Navigator.pop(context, image.path);
      }
    } catch (e) {
      debugPrint("Gallery Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "Camera Capture",
          style: TextStyle(fontSize: 15),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(12, 2, 12, 5),
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: const Color(0xFF12131C),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: const Color(0xFF30313D),
            ),
          ),

          child: Column(
            children: [

              // Top Camera Controls
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  // Close Button
                  controlButton(
                    Icons.close,
                    () {
                      Navigator.pop(context);
                    },
                  ),

                  // Macro Loupe Indicator
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFF20212C),
                      border: Border.all(
                        color: Colors.white12,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: Text(
                      "MACRO LOUPE · ${zoomLevel.toStringAsFixed(1)}X",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),

                  // Flash Button
                  controlButton(
                    flashEnabled
                        ? Icons.flash_on
                        : Icons.flash_off,
                    toggleFlash,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Camera Preview
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 3 / 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),

                      child: Stack(
                        fit: StackFit.expand,
                        children: [

                          // Live Camera
                          if (isCameraReady &&
                              cameraController != null)
                            CameraPreview(cameraController!)

                          else
                            Container(
                              color: const Color(0xFFD5DDE0),
                              child: const Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.camera_alt_outlined,
                                      size: 40,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      "Initializing camera...",
                                      style: TextStyle(
                                        color: Colors.black54,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          // Camera Frame Corners
                          Positioned(
                            top: 18,
                            left: 18,
                            right: 18,
                            bottom: 18,
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: FramePainter(),
                              ),
                            ),
                          ),

                          // Instruction
                          Positioned(
                            bottom: 9,
                            left: 0,
                            right: 0,

                            child: Center(
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),

                                decoration: BoxDecoration(
                                  color: const Color(0xFF171923)
                                      .withValues(alpha: 0.9),
                                  borderRadius:
                                      BorderRadius.circular(4),
                                ),

                                child: const Text(
                                  "Center piece & hallmark inside frame",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 9,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Capture Mode Selector
              Container(
                height: 29,
                decoration: BoxDecoration(
                  color: const Color(0xFF20212C),
                  border: Border.all(
                    color: Colors.white12,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),

                child: Row(
                  children: List.generate(
                    captureModes.length,
                    (index) {
                      bool selected = selectedMode == index;

                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedMode = index;
                            });
                          },

                          child: Container(
                            margin: const EdgeInsets.all(3),

                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFB9C8FF)
                                  : Colors.transparent,
                              borderRadius:
                                  BorderRadius.circular(3),
                            ),

                            child: Center(
                              child: Text(
                                captureModes[index],
                                style: TextStyle(
                                  fontSize: 9,
                                  color: selected
                                      ? const Color(0xFF17244F)
                                      : Colors.white70,
                                  fontWeight: selected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Bottom Camera Controls
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  // Gallery
                  GestureDetector(
                    onTap: selectFromGallery,

                    child: Column(
                      children: [
                        Container(
                          height: 36,
                          width: 36,

                          decoration: BoxDecoration(
                            color: const Color(0xFF20212C),
                            border: Border.all(
                              color: Colors.white24,
                            ),
                            borderRadius:
                                BorderRadius.circular(4),
                          ),

                          child: const Icon(
                            Icons.photo_library_outlined,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          "Gallery",
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Capture Button
                  GestureDetector(
                    onTap: isCameraReady
                        ? captureImage
                        : null,

                    child: Container(
                      height: 55,
                      width: 55,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFBDD0FF),
                        border: Border.all(
                          color: const Color(0xFF416CE0),
                          width: 3,
                        ),
                      ),

                      child: Center(
                        child: Container(
                          height: 43,
                          width: 43,

                          decoration: const BoxDecoration(
                            color: Color(0xFFDCE5FF),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Zoom Button
                  GestureDetector(
                    onTap: toggleZoom,

                    child: Column(
                      children: [
                        Container(
                          height: 36,
                          width: 36,

                          decoration: BoxDecoration(
                            color: const Color(0xFF20212C),
                            border: Border.all(
                              color: Colors.white24,
                            ),
                            borderRadius:
                                BorderRadius.circular(4),
                          ),

                          child: const Icon(
                            Icons.zoom_in,
                            color: Colors.white,
                            size: 19,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "${zoomLevel.toStringAsFixed(1)}x",
                          style: const TextStyle(
                            fontSize: 9,
                            color: Colors.white,
                          ),
                        ),
                      ],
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

  // Small Control Button
  Widget controlButton(
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 35,
        width: 35,

        decoration: BoxDecoration(
          color: const Color(0xFF20212C),
          border: Border.all(
            color: Colors.white24,
          ),
          borderRadius: BorderRadius.circular(5),
        ),

        child: Icon(
          icon,
          color: Colors.white,
          size: 17,
        ),
      ),
    );
  }

  @override
  void dispose() {
    cameraController?.dispose();
    super.dispose();
  }
}

// Camera Frame Painter
class FramePainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {

    final paint = Paint()
      ..color = const Color(0xFFB9C8FF)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const double length = 18;

    // Top Left
    canvas.drawLine(
      const Offset(0, length),
      Offset(0, 0),
      paint,
    );

    canvas.drawLine(
      const Offset(0, 0),
      const Offset(length, 0),
      paint,
    );

    // Top Right
    canvas.drawLine(
      Offset(size.width - length, 0),
      Offset(size.width, 0),
      paint,
    );

    canvas.drawLine(
      Offset(size.width, 0),
      Offset(size.width, length),
      paint,
    );

    // Bottom Left
    canvas.drawLine(
      Offset(0, size.height - length),
      Offset(0, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(0, size.height),
      Offset(length, size.height),
      paint,
    );

    // Bottom Right
    canvas.drawLine(
      Offset(size.width - length, size.height),
      Offset(size.width, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(size.width, size.height - length),
      Offset(size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
