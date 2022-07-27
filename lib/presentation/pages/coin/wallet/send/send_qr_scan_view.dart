import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:staika_app/presentation/components/base_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/27
/// Time: 11:38 오전
class SendQRScanView extends BaseViewWidget {
  SendQRScanView({Key? key}) : super(key: key);

  @override
  Widget buildChildWidget(GetxController? controller) {
    return Column(
      children: <Widget>[
        Expanded(
            flex: 5,
            child: QRView(key: const Key('qr'), onQRViewCreated: _onQRViewCreated))
      ],
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    // this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      print(scanData.code);
    });
  }
}
