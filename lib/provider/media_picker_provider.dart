import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../common_widgets/custom_snakbar.dart';
import '../helpers/navigation_service.dart';

class MediaPickerProvider extends ChangeNotifier {

  List<XFile> mediaList = [];

  final ImagePicker picker = ImagePicker();

  String? fileExtension;

  Future<void> captureImage() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      fileExtension = photo.path.split('.').last.toLowerCase();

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
      notifyListeners();
    NavigationService.goBack();
  }


  Future<void> galleryImage() async {
    final List<XFile> medias = await picker.pickMultipleMedia();

    if (medias.isNotEmpty) {
      for (XFile file in medias) {
        fileExtension = file.path.split('.').last.toLowerCase();
        final fileSizeInBytes = await file.length();
        final fileSizeInMB = fileSizeInBytes / (1024 * 1024);

        if (['jpg', 'jpeg', 'png', 'mp4'].contains(fileExtension)) {
          if (fileSizeInMB <= 100) {
            mediaList.add(file);
          } else {
            showSnakBar(
              title: 'File too large',
              message:
                  'File "${file.name}" is ${fileSizeInMB.toStringAsFixed(2)} MB. Max size is 100 MB.',
            );
          }
        } else {
          showSnakBar(
            title: 'Invalid File',
            message:
                'File "${file.name}" is not supported. Only JPG, PNG, and MP4 formats are allowed.',
          );
        }
      }

      notifyListeners();
      NavigationService.goBack();
    } else {
      showSnakBar(title: 'Oops', message: 'No media selected from gallery.');
      NavigationService.goBack();
    }
  }

  void cleanMedia(int index) {
    mediaList.removeAt(index);
    notifyListeners();
  }
}
