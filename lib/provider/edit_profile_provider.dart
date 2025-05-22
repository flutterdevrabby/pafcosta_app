import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../helpers/navigation_service.dart';
import '../helpers/toast.dart';

class EditProfileProvider extends ChangeNotifier {


    bool _passwordVisible = false;
  bool get passwordVisible => _passwordVisible;
  void togglePasswordVisibility() {
    _passwordVisible = !_passwordVisible;
    notifyListeners();
  }

  //Confirm Password

  bool _confirmPasswordVisible = false;
  bool get confirmPasswordVisible => _confirmPasswordVisible;
  void toggleConfirmPasswordVisibility() {
    _confirmPasswordVisible = !_confirmPasswordVisible;
    notifyListeners();
  }


  
  File? _selectedImage;
  File? get selectedImage => _selectedImage;

  final ImagePicker picker = ImagePicker();
  Future<void> openCamera() async {
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      _selectedImage = File(image.path);
     
      NavigationService.goBack;
    } else {
      ToastUtil.showShortToast(
        title: 'No Selected Image',
        message: 'You have no Captured any Image',
      );
    }
     notifyListeners();
  }

  //
  Future<void> opengallery() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _selectedImage = File(image.path);
      notifyListeners();
      NavigationService.goBack;
    } else {
      ToastUtil.showShortToast(
        title: 'No Selected Image',
        message: 'You have no Selected any Image',
      );
    }
  }
}
