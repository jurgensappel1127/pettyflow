import 'dart:io';

import 'package:flutter/material.dart';

class ReceiptPhotoThumbnail extends StatelessWidget {
  final String? photoPath;

  const ReceiptPhotoThumbnail({super.key, required this.photoPath});

  @override
  Widget build(BuildContext context) {
    final path = photoPath;

    if (path == null || !File(path).existsSync()) {
      return const SizedBox(
        width: 48,
        height: 48,
        child: Icon(Icons.image_not_supported_outlined),
      );
    }

    return Tooltip(
      message: "View receipt photo",
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => _showImageViewer(context, path),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            File(path),
            width: 48,
            height: 48,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  void _showImageViewer(BuildContext context, String path) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900, maxHeight: 700),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: InteractiveViewer(
                  child: Image.file(File(path), fit: BoxFit.contain),
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: IconButton.filledTonal(
                  tooltip: "Close",
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
