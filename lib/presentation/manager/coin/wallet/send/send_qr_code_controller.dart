import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class SendQrCodeController extends BaseGetXController with GetSingleTickerProviderStateMixin {
  final RxString address = RxString('');
  final Rx<double?> qrInfoContainerHeight = 0.0.obs;
  late final AnimationController animationController;
  final LocalSaveUseCase _useCase = LocalSaveUseCase();

  QRViewController? _qrViewController;

  final GlobalKey key = GlobalKey(debugLabel: 'QR');

  final RxBool hasCameraPermission = false.obs;

  @override
  void onInit() {
    super.onInit();
    Permission.camera.status.then((value) {
      hasCameraPermission.value = value.isGranted;

      // 권한이 없다면
      if (!value.isGranted) {
        // 권한 요청
        Permission.camera.request().then((value) async {
          // 거절
          if (!value.isGranted) {
            if (value.isPermanentlyDenied) {
              if (await _useCase.loadAlreadyAccessedPermissionOfCamera()) {
                sendErrorMessage(Lang.current.enable_camera_for_qr, type: ErrorViewType.confirm, title: Lang.current.camera_access);
              }
              // aOS(다시보지않기) / iOS(거절)
              else {
                await _useCase.saveAccessedPermissionOfCamera();
                Get.back();
              }
            }
            // aOS 전용
            else {
              Get.back();
            }
          }
          hasCameraPermission.value = value.isGranted;
        });
      }
    });
    animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat(reverse: true);
  }

  setQRViewController(QRViewController controller) {
    _qrViewController = controller;
    if (Platform.isAndroid) {
      _qrViewController?.pauseCamera();
    }
    _qrViewController?.resumeCamera();
    _qrViewController?.scannedDataStream.first.then((value) => _postAddress(value.code));
  }

  @override
  void onClose() {
    animationController.dispose();
    _qrViewController?.dispose();
    super.onClose();
  }

  void _postAddress(String? address) {
    if (address == null) {
      _qrViewController?.scannedDataStream.first.then((value) => _postAddress(value.code));
      return;
    }
    QrEvent qrEvent = QrEvent(address);
    RxEventBus.getInstance().postEvent(qrEvent);
    Get.back();
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return List.empty();
  }
}
