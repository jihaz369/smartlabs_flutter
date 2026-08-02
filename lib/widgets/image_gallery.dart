import 'package:flutter/material.dart';
import '../theme/colors.dart';

class ImageGallery extends StatelessWidget {
  final List<String> imagePaths;
  const ImageGallery({super.key, required this.imagePaths});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imagePaths.length,
        itemBuilder: (context, index) => Container(
          width: 120,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            color: CyberColors.bgElevated,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: CyberColors.border),
          ),
          child: const Center(child: Icon(Icons.image, color: CyberColors.textMuted)),
        ),
      ),
    );
  }
}
