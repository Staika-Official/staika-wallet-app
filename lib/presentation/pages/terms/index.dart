import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Terms extends StatelessWidget {
  const Terms({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String termName = Get.arguments['termName'];

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text('약관 ${termName}'), ElevatedButton(onPressed: () => Get.back(), child: Text("뒤로가기"))],
        ),
      ),
    );
  }
}
