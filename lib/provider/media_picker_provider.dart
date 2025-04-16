import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../common_widgets/custom_snakbar.dart';
import '../helpers/navigation_service.dart';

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
      showSnakBar(title: 'No Image Selected', message: '');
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

  ///
  ///
  ///
  /// for multiple Videos\
  /// \

  /* 
List<XFile> mediaList = [];

  final ImagePicker picker = ImagePicker();

  String? fileExtension;

  Future<void> captureImage() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      // Get file extension
      fileExtension = photo.path.split('.').last.toLowerCase();

      // Check if the extension is jpg or png
      if (fileExtension == 'jpg' ||
          fileExtension == 'jpeg' ||
          fileExtension == 'png') {
        mediaList.add(photo);
      } else {
        showSnakBar(
          title: 'Invalid File',
          message: 'Only JPG and PNG formats are allowed.',
        );
      }
    } else {
      showSnakBar(title: 'Oops', message: 'You did not capture an image.');
    }

    NavigationService.goBack();
    notifyListeners();
  }

  Future<void> galleryImage() async {
    // Pick multiple images and videos
    final List<XFile> medias = await picker.pickMultipleMedia();

    if (medias.isNotEmpty) {
      for (XFile file in medias) {
        // Get the file extension
        fileExtension = file.path.split('.').last.toLowerCase();

        // Check if the extension is jpg, jpeg, png, or mp4
        if (fileExtension == 'jpg' ||
            fileExtension == 'jpeg' ||
            fileExtension == 'png' ||
            fileExtension == 'mp4') {
          mediaList.add(file);
        } else {
          showSnakBar(
            title: 'Invalid File',
            message:
                'File ${file.name} is not supported. Only JPG, PNG, and MP4 formats are allowed.',
          );
        }
      }

      NavigationService.goBack();
      notifyListeners();
    } else {
      showSnakBar(title: 'Oops', message: 'No media selected from gallery.');
      NavigationService.goBack();
    }
  } */
}
