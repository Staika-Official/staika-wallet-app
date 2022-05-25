import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Faq extends StatelessWidget {
  const Faq({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text('FAQ'), ElevatedButton(onPressed: () => Get.back(), child: Text("뒤로가기"))],
        ),
      ),
    );
  }
}
