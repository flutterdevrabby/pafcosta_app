import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageVideoPickerProvider extends ChangeNotifier {
  File? _selectedImageVideoFile;

  File? get selectedImageVideoFile => _selectedImageVideoFile;

  final ImagePicker _picker = ImagePicker();

  // Picked a Image WHen you will open your camera and Capture
  Future<void> openCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      _selectedImageVideoFile = File(image.path);
      notifyListeners();
    } else {}
  }

  // Gallery a Image Picker
  Future<void> openGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _selectedImageVideoFile = File(image.path);
      notifyListeners();
    } else {}
  }

  // Video a Picked
  Future<void> openGalleryVideo() async {
    final XFile? image = await _picker.pickVideo(source: ImageSource.gallery);
    if (image != null) {
      _selectedImageVideoFile = File(image.path);
      notifyListeners();
    } else {}
  }
}
