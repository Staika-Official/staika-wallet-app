import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/coin/wallet/recive/coin_receive_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/08
/// Time: 6:04 오후

class WalletReceive extends BaseViewWidget<CoinReceiveController> {
  final logic = Get.put(CoinReceiveController());

  WalletReceive({Key? key}) : super(key: key, controller: CoinReceiveController());

  Widget setQRContents(CoinReceiveController controller) {
    logic.getQRData();
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        QrImage(
          data: logic.rxQRCodeData.value,
          version: QrVersions.auto,
          size: 165,
        ),
        const SizedBox(height: 21),
        Text(logic.rxQRCodeData.value),
        const SizedBox(height: 26),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(133, 55),
            primary: Colors.white10,
          ),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: logic.rxQRCodeData.value));
            Get.rawSnackbar(
                message: "Message",
                snackPosition: SnackPosition.BOTTOM,
                margin: const EdgeInsets.only(bottom: 100));
            // Get.snackbar('', '주소가 복사 되었습니다.',snackPosition: SnackPosition.BOTTOM);
          },
          child: const Text(
            '주소 복사',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  @override
  Widget buildChildWidget(CoinReceiveController? controller) {
    return Column(
      children: [
        Expanded(
          flex: 7,
          child: Obx(
            () => setQRContents(logic),
          ),
        ),
        Expanded(
          flex: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(133, 55),
                    primary: Colors.black,
                  ),
                  onPressed: () async {
                    await Share.share(logic.rxQRCodeData.value);
                  },
                  child: const Text(
                    '주소 공유',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(
                height: 45,
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget setAppbarTitleChildWidget(CoinReceiveController? controller) {
    return const Text(
      '받기',
      style: TextStyle(color: Colors.black),
    );
  }
}
