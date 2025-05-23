import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pafcosta/features/record_evidance/model/record_media__model.dart';
import 'package:pafcosta/helpers/navigation_service.dart';

import '../helpers/toast.dart';

class RecordEvidanceMediaProvider extends ChangeNotifier {
  // List of Item
  final List<RecordEvidanceMediaFileModel> mediaList = [];

  final ImagePicker picker = ImagePicker();

  // Check duplicate Item
  bool _isDuplicate(String fileName) {
    return mediaList.any((media) => media.fileName == fileName);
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

      mediaList.add(
        RecordEvidanceMediaFileModel(
          fileExtension: fileExtension,
          sizeInMB: fileSizeInMB,
          fileName: file.name,
          path: file.path,
        ),
      );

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
            'webp',
            'ogg',
            'pdf',
            'odt',
            'doc',
            'docx',
            'xls',
            'xlsx',
            'odc',
          ].contains(fileExtension);

          if (!isValidFormat) {
            ToastUtil.showShortToast(
              title: 'Invalid File',
              message: '${file.name} is not supported.',
            );
            continue;
          }
          if (!await File(file.path).exists()) {
            ToastUtil.showShortToast(
              title: 'File not found',
              message: '${file.name} does not exist.',
            );
            return; // or continue; in the loop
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

          mediaList.add(
            RecordEvidanceMediaFileModel(
              fileExtension: fileExtension,
              sizeInMB: fileSizeInMB,
              fileName: file.name,
              path: file.path,
            ),
          );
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
    mediaList.removeAt(index);
    notifyListeners();
  }

  void cleanMediaAll() {
    mediaList.clear();
    notifyListeners();
  }
}
