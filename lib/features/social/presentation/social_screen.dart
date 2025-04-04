import 'package:flutter/material.dart';

import '../../../common_widgets/custom_appbar.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen> {
  @override
   Widget build(BuildContext context) {
    return Scaffold(appBar: CustomAppBar(title: 'Social Screen'));
  }
}
