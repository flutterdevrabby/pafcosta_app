import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../helpers/navigation_service.dart';
import '../helpers/toast.dart';

class SocialMediaProvider extends ChangeNotifier {

    
  // List of Item
  final List<XFile> _mediaList = [];

  List<XFile> get selectedImages => _mediaList;

  final ImagePicker picker = ImagePicker();

  // Check duplicate Item
  bool _isDuplicate(String fileName) {
    return _mediaList.any((media) => media.name == fileName);
  }

  //Capture a Photo
  Future<void> captureImage() async {
    final XFile? file = await picker.pickImage(source: ImageSource.camera);
    if (file != null) {
      final fileExtension = file.path.split('.').last.toLowerCase();
      final fileSizeInBytes = await file.length();
      final fileSizeInMB = fileSizeInBytes / (1024 * 1024);
      final isValidFormat = [
        'jpg',
        'jpeg',
        'png',
        'mp4',
      ].contains(fileExtension);

      if (!isValidFormat) {
        ToastUtil.showShortToast(
          title: 'Invalid File',
          message:
              '${file.name} is not supported. Only JPG, PNG, and MP4 formats are allowed.',
        );
        return;
      }

      if (fileSizeInMB > 100) {
        ToastUtil.showShortToast(
          title: 'File too large',
          message:
              '${file.name} is ${fileSizeInMB.toStringAsFixed(2)} MB. Max allowed is 100 MB.',
        );
        return;
      }

      if (_isDuplicate(file.name)) {
        ToastUtil.showShortToast(
          title: 'Already Selected',
          message: '${file.name} has already been selected.',
        );
        return;
      }

      _mediaList.add(file);

      notifyListeners();
      NavigationService.goBack;
    } else {
      ToastUtil.showShortToast(
        title: 'No Item Seleted',
        message: 'You have no capture any Image.',
      );
    }
  }

  // Picked Multiple Image and Videos
  Future<void> galleryImage() async {
    try {
      final List<XFile> listMedia = await picker.pickMultipleMedia();

      if (listMedia.isNotEmpty) {
        //  bool anyAdded = false;

        for (XFile file in listMedia) {
          final fileExtension = file.path.split('.').last.toLowerCase();
          final fileSizeInBytes = await file.length();
          final fileSizeInMB = fileSizeInBytes / (1024 * 1024);

          final isValidFormat = [
            'jpg',
            'jpeg',
            'png',
            'mp4',
          ].contains(fileExtension);

          if (!isValidFormat) {
            ToastUtil.showShortToast(
              title: 'Invalid File',
              message:
                  '${file.name} is not supported. Only JPG, PNG, and MP4 formats are allowed.',
            );
            continue;
          }

          if (fileSizeInMB > 100) {
            ToastUtil.showShortToast(
              title: 'File too large',
              message:
                  '${file.name} is ${fileSizeInMB.toStringAsFixed(2)} MB. Max allowed is 100 MB.',
            );
            continue;
          }

          if (_isDuplicate(file.name)) {
            ToastUtil.showShortToast(
              title: 'Already Selected',
              message: '${file.name} has already been selected.',
            );
            continue;
          }

          _mediaList.add(file);
        }
        notifyListeners();
        NavigationService.goBack;
      }
    } catch (e) {
      ToastUtil.showShortToast(
        title: 'Error',
        message: 'Something went wrong: $e',
      );
    }
  }

  void cleanMedia(int index) {
    _mediaList.removeAt(index);
    notifyListeners();
  }
  void cleanAll() {
    _mediaList.clear();
    notifyListeners();
  } 
}
