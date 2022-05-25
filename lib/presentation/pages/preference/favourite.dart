import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Favourite extends StatelessWidget {
  const Favourite({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text('즐겨찾기'), ElevatedButton(onPressed: () => Get.back(), child: Text("뒤로가기"))],
        ),
      ),
    );
  }
}
