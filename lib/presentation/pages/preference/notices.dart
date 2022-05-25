import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Notices extends StatelessWidget {
  const Notices({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text('공지사항'), ElevatedButton(onPressed: () => Get.back(), child: Text("뒤로가기"))],
        ),
      ),
    );
  }
}
