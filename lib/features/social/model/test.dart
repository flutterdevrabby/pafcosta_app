/* import 'dart:developer';

import 'package:flutter/material.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
    Set<int> isLikeList = {};

  void toogleLikeUpdate(int index) {
    setState(() {
      if (isLikeList.contains(index)) {
        isLikeList.remove(index);
      } else {
        isLikeList.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: ListView.builder(
        itemCount: 20,
        itemBuilder: (_, index) {
          return ListTile(
            trailing: IconButton(
              onPressed: () {
                toogleLikeUpdate(index);
                log(index.toString());
              },
              icon: Icon( isLikeList.contains(index) ? Icons.linked_camera : Icons.library_add),
            ),
          );
        },
      ),
    );
  }
}
 */