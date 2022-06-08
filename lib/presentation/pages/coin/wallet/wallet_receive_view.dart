import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:staika_app/presentation/pages/coin/coin_receive_controller.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';


/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/08
/// Time: 6:04 오후

class WalletReceive extends StatelessWidget {
  final logic = Get.put(CoinReceiveController());
   WalletReceive({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        shadowColor: Colors.transparent,
        title: const Text(
          '받기',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Column(
                  children: [
                    QrImage(
                      data: logic.getQRData(),
                      version: QrVersions.auto,
                      size: 165,
                    ),
                    const SizedBox(height: 21),
                    Text(logic.getQRData()),
                    const SizedBox(height: 26),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(133, 55),
                        primary: Colors.white10,
                      ),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: logic.getQRData()));
                        Get.rawSnackbar(message: "Message",snackPosition: SnackPosition.BOTTOM,margin:const EdgeInsets.only(bottom: 100));
                        // Get.snackbar('', '주소가 복사 되었습니다.',snackPosition: SnackPosition.BOTTOM);


                      },
                      child: const Text(
                        '주소 복사',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  ],
                ),
              ),

            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(133, 55),
                    primary: Colors.black,
                  ),
                  onPressed: () async {
                   await Share.share(logic.getQRData());
                  },
                  child: const Text(
                    '주소 공유',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 45,),
            ],)
        ],

      ),
    );
  }
}
