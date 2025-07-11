import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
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

  final RxBool hasCameraPermission = false.obs;
  bool _isProcessing = false;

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

  void onDetect(BarcodeCapture capture) {
    if (_isProcessing) return;

    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      _isProcessing = true;
      final String? code = barcodes.first.rawValue;
      _postAddress(code);
    }
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }

  void _postAddress(String? address) {
    if (address == null) {
      _isProcessing = false;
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