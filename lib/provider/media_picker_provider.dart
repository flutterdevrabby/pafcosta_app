import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pafcosta/helpers/navigation_service.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import '../common_widgets/custom_snakbar.dart';

class MediaPickerProvider extends ChangeNotifier {
  File? _selectedMediaFile;

  File? get selectedMediaFile => _selectedMediaFile;

  final ImagePicker _picker = ImagePicker();

  // Picked a Image When you will open your camera and Capture
  Future<void> openCamera(BuildContext context) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      _selectedMediaFile = File(image.path);
      NavigationService.goBack;
    } else {
      showAwesomeSnackBar(
        
        // ignore: use_build_context_synchronously
        conText: context,
        title: 'No Image Selected',
        message: '',
        contentType: ContentType.success,
      );
    }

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
}
