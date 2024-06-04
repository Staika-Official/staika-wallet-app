import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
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
        QrImageView(
          data: controller.publicKey.value,
          version: QrVersions.auto,
          size: 165,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
          child: Text(
            controller.publicKey.value,
            style: const TextStyle(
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
          color: const Color(0xfff4f4f4),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
          ),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: controller.publicKey.value));
            showSnackBar(
              contentText: Lang.current.address_copied,
            );
            // Get.snackbar('', '주소가 복사 되었습니다.',snackPosition: SnackPosition.BOTTOM);
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset('assets/images/icons/icon_copy.svg'),
              Text(
                Lang.current.copy_address,
                style: const TextStyle(color: Color(0xff7b7b7b), fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 72.0),
          child: SvgPicture.asset('assets/images/ico_staika_logo_hori.svg'),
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
                child: Text(
                  Lang.current.share_address,
                  style: const TextStyle(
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
    return Text(
      Lang.current.receive,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
