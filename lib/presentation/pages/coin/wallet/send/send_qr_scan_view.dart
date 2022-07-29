import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_qr_code_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/27
/// Time: 11:38 오전
class SendQRScanView extends BaseViewWidget<SendQrCodeController> {
  SendQRScanView({Key? key}) : super(key: key, useDefaultContainer: false, controller: SendQrCodeController());

  @override
  Widget buildChildWidget(SendQrCodeController? controller) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black,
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
      body: SafeArea(
        child: Stack(
          children: [
            MobileScanner(
              onDetect: (value, arg) {
                controller!.postAddress(value.rawValue);
              },
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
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
                  Obx(() {
                    return SizedBox(
                      height: controller!.qrInfoContainerHeight.value,
                    );
                  }),
                ],
              ),
            ),
            Positioned.fill(
              child: ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  Colors.black,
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
                          Obx(() {
                            return SizedBox(
                              height: controller!.qrInfoContainerHeight.value,
                            );
                          }),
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
                      ),
                      PositionedTransition(
                        rect: RelativeRectTween(
                          begin: const RelativeRect.fromLTRB(-15, 30, -15, (270 - 37)),
                          end: const RelativeRect.fromLTRB(-15, (270 - 37), -15, 30),
                        ).animate(CurvedAnimation(parent: controller!.animationController, curve: Curves.easeInOut)),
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
                  Padding(
                    key: controller.qrInfoContainer,
                    padding: const EdgeInsets.only(
                      top: 50,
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
                        const Padding(
                          padding: EdgeInsets.only(left: 7),
                          child: Text(
                            'QR코드를 스캔하세요',
                            style: TextStyle(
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
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
