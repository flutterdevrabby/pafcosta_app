import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

class CustomAwesomeSnackBar extends StatefulWidget {
  const CustomAwesomeSnackBar({super.key});

  @override
  State<CustomAwesomeSnackBar> createState() => _CustomAwesomeSnackBarState();
}

class _CustomAwesomeSnackBarState extends State<CustomAwesomeSnackBar> {
  @override
  Widget build(BuildContext context) {
    return AwesomeSnackbarContent(
      title: 'Congratuations',
      message: 'I am Working',
      contentType: ContentType.success,
    );
  }
}
