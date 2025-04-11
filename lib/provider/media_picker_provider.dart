import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

class MediaPickerProvider extends ChangeNotifier {
  File? _selectedMediaFile;

  File? get selectedMediaFile => _selectedMediaFile;

  final ImagePicker _picker = ImagePicker();

  // Picked a Image When you will open your camera and Capture
  Future<void> openCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      _selectedMediaFile = File(image.path);
      NavigationService.goBack;
    } else {}

    notifyListeners();
  }

  // Gallery a Image Picker
  Future<void> openGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _selectedMediaFile = File(image.path);
      NavigationService.goBack;
    } else {}

    notifyListeners();
  }

  // Video a Picked
  Future<void> openGalleryVideo() async {
    final XFile? image = await _picker.pickVideo(source: ImageSource.gallery);
    if (image != null) {
      _selectedMediaFile = File(image.path);
      NavigationService.goBack;
    } else {}
    notifyListeners();
  }
}
