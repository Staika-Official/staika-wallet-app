import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Verification extends StatelessWidget {
  const Verification({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [Text('본인인증'), ElevatedButton(onPressed: () => Get.back(), child: Text("뒤로가기"))],
          ),
        ),
      ),
    );
  }
}
