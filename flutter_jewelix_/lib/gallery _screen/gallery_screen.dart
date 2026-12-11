
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class GalleryUploadScreen extends StatefulWidget {
  const GalleryUploadScreen({super.key});

  @override
  State<GalleryUploadScreen> createState() =>
      _GalleryUploadScreenState();
}

class _GalleryUploadScreenState extends State<GalleryUploadScreen> {

  final ImagePicker picker = ImagePicker();

  List<XFile> selectedImages = [];

  final Color primaryBlue = const Color(0xFF003FAD);

  String selectedAlbum = "Recent Photos";

  // Select Images
  Future<void> browseImages() async {
    try {
      final List<XFile> images =
          await picker.pickMultiImage(
        imageQuality: 90,
      );

      if (images.isNotEmpty) {
        setState(() {
          for (final image in images) {
            if (!selectedImages.any(
              (selected) => selected.path == image.path,
            )) {
              selectedImages.add(image);
            }
          }
        });
      }
    } catch (e) {
      debugPrint("Image selection error: $e");
    }
  }

  // Toggle Image Selection
  void toggleImage(XFile image) {
    setState(() {
      if (selectedImages.any(
        (item) => item.path == image.path,
      )) {
        selectedImages.removeWhere(
          (item) => item.path == image.path,
        );
      } else {
        selectedImages.add(image);
      }
    });
  }

  // Check Selected Image
  bool isSelected(XFile image) {
    return selectedImages.any(
      (item) => item.path == image.path,
    );
  }

  // Continue to Preview
  void continueToPreview() {
    if (selectedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select at least one photo"),
        ),
      );
      return;
    }

    Navigator.pop(
      context,
      selectedImages.map((image) => image.path).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),

      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "Gallery Upload",
          style: TextStyle(fontSize: 15),
        ),
      ),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(10, 2, 10, 5),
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
                      color: Colors.black87,
                    ),
                  ),

                  const Expanded(
                    child: Text(
                      "Select Photo",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),

                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: Text(
                      "${selectedImages.length} SELECTED",
                      style: const TextStyle(
                        fontSize: 8,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),

              const Divider(height: 12),

              const SizedBox(height: 5),

              // Album and Format Row
              Row(
                children: [

                  PopupMenuButton<String>(
                    onSelected: (value) {
                      setState(() {
                        selectedAlbum = value;
                      });
                    },

                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: "Recent Photos",
                        child: Text("Recent Photos"),
                      ),
                      const PopupMenuItem(
                        value: "All Photos",
                        child: Text("All Photos"),
                      ),
                    ],

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 7,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),

                      child: Row(
                        children: [
                          Text(
                            selectedAlbum,
                            style: const TextStyle(fontSize: 9),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  const Text(
                    "JPG, PNG, HEIC",
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Jewellery Image Grid
              Expanded(
                child: selectedImages.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.photo_library_outlined,
                              size: 45,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "No photos selected",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "Browse your device to select jewellery images",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 9,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: EdgeInsets.zero,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 7,
                          mainAxisSpacing: 7,
                          childAspectRatio: 1,
                        ),

                        itemCount: selectedImages.length,

                        itemBuilder: (context, index) {
                          final image = selectedImages[index];

                          final selected = isSelected(image);

                          return GestureDetector(
                            onTap: () {
                              toggleImage(image);
                            },

                            child: Stack(
                              children: [

                                // Image
                                Positioned.fill(
                                  child: ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(6),

                                    child: Image.file(
                                      File(image.path),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                // Selected Border
                                if (selected)
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: primaryBlue,
                                          width: 1.5,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(6),
                                      ),
                                    ),
                                  ),

                                // Selection Indicator
                                if (selected)
                                  Positioned(
                                    top: 7,
                                    right: 7,

                                    child: Container(
                                      height: 19,
                                      width: 19,

                                      decoration: BoxDecoration(
                                        color: primaryBlue,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 1,
                                        ),
                                      ),

                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 13,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 10),

              // Browse Device Files
              SizedBox(
                width: double.infinity,
                height: 40,

                child: OutlinedButton.icon(
                  onPressed: browseImages,

                  icon: const Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 15,
                    color: Color(0xFF003FAD),
                  ),

                  label: const Text(
                    "Browse device files",
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF003FAD),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFFF4F1FC),
                    side: const BorderSide(
                      color: Color(0xFFE0DCEC),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),

              const Spacer(),

              const Divider(),

              const SizedBox(height: 5),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 39,

                child: ElevatedButton(
                  onPressed: continueToPreview,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  child: const Text(
                    "Continue to Preview",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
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
