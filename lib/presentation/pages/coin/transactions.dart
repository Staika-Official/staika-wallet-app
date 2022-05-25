import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CoinTransactions extends StatelessWidget {
  const CoinTransactions({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String coinName = Get.arguments['coinName'];

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Text('${coinName} 내역'), ElevatedButton(onPressed: () => Get.back(), child: Text("뒤로가기"))],
        ),
      ),
    );
  }
}
