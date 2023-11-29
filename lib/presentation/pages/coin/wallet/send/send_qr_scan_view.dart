import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/error_view_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_qr_code_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/27
/// Time: 11:38 오전
class SendQRScanView extends BaseViewWidget<SendQrCodeController> {
  SendQRScanView({Key? key}) : super(key: key, useDefaultContainer: false, controller: SendQrCodeController());

  @override
  Widget buildChildWidget(SendQrCodeController? controller) {
    controller!;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SizedBox(
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => Get.back(),
                    child: SvgPicture.asset(
                      fit: BoxFit.fitWidth,
                      'assets/images/icons/icon_chevron_left_white.svg',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Obx(() {
        return controller.hasCameraPermission.isFalse
            ? const SizedBox(width: double.infinity, height: double.infinity)
            : Stack(
                children: [
                  QRView(
                    key: controller.key,
                    overlay: QrScannerOverlayShape(
                      cutOutSize: 270,
                      borderRadius: 12,
                    ),
                    onQRViewCreated: (con) {
                      controller.setQRViewController(con);
                    },
                  ),
                  Center(
                    child: Container(
                      width: 270,
                      height: 270,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(
                            0xffacebff,
                          ),
                          style: BorderStyle.solid,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        Color.fromARGB(77, 0, 0, 0),
                        BlendMode.srcOut,
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                backgroundBlendMode: BlendMode.dstOut,
                              ),
                            ),
                          ),
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 270,
                                  height: 270,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: const Color(
                                        0xffacebff,
                                      ),
                                      style: BorderStyle.solid,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          fit: StackFit.loose,
                          children: [
                            Container(
                              width: 270,
                              height: 270,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            PositionedTransition(
                              rect: RelativeRectTween(
                                begin: const RelativeRect.fromLTRB(-15, 30, -15, (270 - 37)),
                                end: const RelativeRect.fromLTRB(-15, (270 - 37), -15, 30),
                              ).animate(CurvedAnimation(parent: controller.animationController, curve: Curves.easeInOut)),
                              child: Container(
                                height: 7,
                                decoration: BoxDecoration(
                                  color: const Color(0xff3cd0f8),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color.fromRGBO(0, 0, 0, 0.1),
                                      offset: Offset(0, 0),
                                      blurRadius: 2,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 330,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: SvgPicture.asset(
                              'assets/images/icons/icon_qr.svg',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 7),
                            child: Text(
                              Lang.current.scan_qr,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                height: 28 / 20,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              );
      }),
    );
  }

  @override
  void showErrorMessage(ErrorMessageEvent event, ErrorView view) {
    switch (event.type) {
      case ErrorViewType.normal:
        super.showErrorMessage(event, view);
        break;
      case ErrorViewType.confirm:
        showBottom(
            height: getContext().height * 0.35,
            contentsWidget: view.defaultErrorBottomWidget(event.message, () {
              if (Get.isOverlaysOpen) {
                Get.back();
              }
              Get.back();
              openAppSettings();
            }, () {
              if (Get.isOverlaysOpen) {
                Get.back();
              }
              Get.back();
            }, title: event.title));
        break;
    }
  }
}
