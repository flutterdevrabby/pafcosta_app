import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pafcosta/helpers/di.dart';

import '../../../constants/app_constants.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  void sendPostComment() async {
    final dio = Dio();

    final url =
        'https://sandbox.iva.makeasy.pt/wp-json/rdo-task-points/v1/social-posts/comment';

    // Request body
    final data = {
      "post_id": "313",
      "content": "Isto é um teste de comentário enviado da API14212",
    };

    try {
      final response = await dio.post(
        url,
        data: data,
        options: Options(
          headers: {
            "Content-Type": "application/json",

            "Authorization":
                "Bearer ${appData.read(kKeyAccessToken)}",
           /*  "Authorization":
                "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczpcL1wvc2FuZGJveC5pdmEubWFrZWFzeS5wdCIsImlhdCI6MTc0OTUyODQ0OSwibmJmIjoxNzQ5NTI4NDQ5LCJleHAiOjE3NTAwNDY4NDksImRhdGEiOnsidXNlcl9pZCI6NSwidXNlcl9sb2dpbiI6ImpvYW9fc2lsdmFfMTc0Mzc3OTUzNSIsInVzZXJfZW1haWwiOiJleGFtcGxlLnVwZGF0ZWRAZG9tYWluLmNvbSIsInVzZXJfcm9sZXMiOlsic3Vic2NyaWJlciJdfX0=.phu6D7WflD2c2tN8R/WBsrxCsRhMxZetE1CIigM4YRk=", */
          },
        ),
      );

      if (response.statusCode == 201) {
        log("Comment sent successfully!");
        log("Response: ${response.data}");
      } else {
        log("Failed to send comment: ${response.statusCode}");
      }
    } catch (e) {
      log("Error occurred: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: MaterialButton(
          onPressed: () {
            sendPostComment();
          },
          child: Text('Click Here'),
        ),
      ),
    );
  }
}
