import 'package:flutter/material.dart';

class SocialNewsTabProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  final List<String> itemList = ['Tudo', 'Empresa', 'Tendências'];

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
