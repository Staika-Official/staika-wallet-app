import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
  WalletReceive({Key? key}) : super(key: key, controller: CoinReceiveController());

  Widget setQRContents(CoinReceiveController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        QrImage(
          data: controller.publicKey.value,
          version: QrVersions.auto,
          size: 165,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
          child: Text(
            controller.publicKey.value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 20 / 14,
              color: Color(0xffa5a5a5),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        MaterialButton(
          height: 48,
          elevation: 0,
          color: Color(0xfff4f4f4),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
          ),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: controller.publicKey.value));
            showSnackbar(
              contentText: const Text(
                '주소가 복사 되었습니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            );
            // Get.snackbar('', '주소가 복사 되었습니다.',snackPosition: SnackPosition.BOTTOM);
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset('assets/images/icons/icon_copy.svg'),
              const Text(
                '주소 복사',
                style: TextStyle(color: Color(0xff7b7b7b), fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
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
          child: Obx(
            () => setQRContents(controller!),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, bottom: 20),
              child: MaterialButton(
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13),
                  ),
                ),
                onPressed: () async {
                  final box = getContext().findRenderObject() as RenderBox?;

                  await Share.share(
                    '${controller!.publicKey.value} ', //TODO. 공백이 있어야만 스트링으로 인식되는 문제가 있음
                    sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
                  );
                },
                child: const Text(
                  '주소 공유',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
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
