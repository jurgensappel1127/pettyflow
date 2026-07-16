import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class ImageService {
  static final ImagePicker _picker = ImagePicker();

  static Future<String?> pickFromCamera() async {
    final image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image == null) return null;

    return _copyToAppFolder(File(image.path));
  }

  static Future<String?> pickFromGallery() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return null;

    return _copyToAppFolder(File(image.path));
  }

  static Future<String> _copyToAppFolder(File file) async {
    final directory = await getApplicationDocumentsDirectory();

    final receiptsFolder = Directory(path.join(directory.path, "receipts"));

    if (!await receiptsFolder.exists()) {
      await receiptsFolder.create(recursive: true);
    }

    final filename =
        "${DateTime.now().millisecondsSinceEpoch}${path.extension(file.path)}";

    final savedFile = await file.copy(path.join(receiptsFolder.path, filename));

    return savedFile.path;
  }

  static Future<void> deleteImage(String? imagePath) async {
    if (imagePath == null) return;

    final file = File(imagePath);

    if (await file.exists()) {
      await file.delete();
    }
  }
}
