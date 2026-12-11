import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/ai%20processing%20screen/ai_processing_screen.dart';
import 'package:flutter_jewelix_/camera%20capture%20screen/camera_capture_screen.dart';
import 'package:flutter_jewelix_/gallery%20_screen/gallery_screen.dart';
import 'package:flutter_jewelix_/identification%20screen/identification_scree.dart';
import 'package:flutter_jewelix_/image%20screen/image_preview_screen.dart';

/// Orchestrates the multi-step jewellery capture, preview, AI processing,
/// and identification result navigation flow.
class ScanFlow {
  ScanFlow._();

  static const String sampleJewelleryUrl =
      'https://images.unsplash.com/photo-1605100804763-247f67b3557e';

  /// Launches the camera capture flow and chains into preview, AI processing,
  /// and identification result. Loops back to camera if the user taps Retake.
  static Future<void> startCameraScan(BuildContext context) async {
    await _startCameraWithNavigator(Navigator.of(context));
  }

  /// Launches the gallery picker flow and chains into preview, AI processing,
  /// and identification result.
  static Future<void> startGalleryUpload(BuildContext context) async {
    final navigator = Navigator.of(context);
    final selectedPaths = await navigator.push<List<String>>(
      MaterialPageRoute(
        builder: (_) => const GalleryUploadScreen(),
      ),
    );

    if (selectedPaths == null || selectedPaths.isEmpty || !navigator.mounted) {
      return;
    }

    final shouldRetake =
        await _runPreviewAndIdentify(navigator, selectedPaths.first);
    if (shouldRetake && navigator.mounted) {
      await _startCameraWithNavigator(navigator);
    }
  }

  /// Starts the identification flow directly from an existing image path or URL.
  static Future<void> startFromImage(
    BuildContext context,
    String imagePath,
  ) async {
    final navigator = Navigator.of(context);
    final shouldRetake = await _runPreviewAndIdentify(navigator, imagePath);
    if (shouldRetake && navigator.mounted) {
      await _startCameraWithNavigator(navigator);
    }
  }

  static Future<void> _startCameraWithNavigator(NavigatorState navigator) async {
    while (navigator.mounted) {
      final capturedPath = await navigator.push<String>(
        MaterialPageRoute(
          builder: (_) => const CameraCaptureScreen(),
        ),
      );

      if (capturedPath == null || !navigator.mounted) return;

      final shouldRetake =
          await _runPreviewAndIdentify(navigator, capturedPath);
      if (!shouldRetake) return;
    }
  }

  static Future<bool> _runPreviewAndIdentify(
    NavigatorState navigator,
    String imagePath,
  ) async {
    final previewResult = await navigator.push<String>(
      MaterialPageRoute(
        builder: (_) => ImagePreviewScreen(imagePath: imagePath),
      ),
    );

    if (previewResult == 'retake') {
      return true;
    }
    if (previewResult == null || !navigator.mounted) {
      return false;
    }

    final aiResult = await navigator.push<Map<String, dynamic>>(
      MaterialPageRoute(
        builder: (_) => AIProcessingScreen(imagePath: previewResult),
      ),
    );

    if (aiResult == null || aiResult['success'] != true || !navigator.mounted) {
      return false;
    }

    await navigator.push(
      MaterialPageRoute(
        builder: (_) => IdentificationResultScreen(
          imagePath: (aiResult['imagePath'] as String?) ?? previewResult,
        ),
      ),
    );
    return false;
  }
}
