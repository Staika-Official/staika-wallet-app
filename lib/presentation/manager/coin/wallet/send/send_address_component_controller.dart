import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/components/mixin/same_public_key_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 5:50 오후
class SendAddressComponentController extends BaseGetXController with SamePublicKeyMixin {
  final RxString address = RxString('');
  final Rx<QrEvent> qrEvent = Rx(QrEvent(''));
  final TextEditingController textEditingController = TextEditingController();
  late final OnEventQrScan _eventQrScan;
  late final Worker _rxWorker;
  final RxBool _isNftTransaction = RxBool(false);

  @override
  void onInit() {
    _rxWorker = streamEvent();
    _eventQrScan = OnEventQrScan(qrEvent);
    super.onInit();

    _isNftTransaction.value = Get.arguments == null ? false : Get.arguments['isNft'];
  }

  @override
  void onClose() {
    _eventQrScan.unregisterListener();
    _rxWorker.dispose();
    super.onClose();
  }

  Worker streamEvent() {
    return ever(qrEvent, (_) {
      textEditingController.text = qrEvent.value.address;
      address.value = qrEvent.value.address;
    });
  }

  next() async {
    final SendModel model = SendModel(publicKey: address.value);
    isSamePublicKey(model).then((value) {
      model.whereType = WhereFromSelectMemberType.address;
      if (_isNftTransaction.value) {
        Get.back(result: model);
      } else {
        RxEventBus.getInstance().postOneEvent(model);
        Get.toNamed(Routes.coinPrice);
      }
    }, onError: (error) => sendErrorMessage(error));
  }

  getClipboardData() async {
    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);

    if (data != null && data.text != null) {
      address.value = data.text!;
      textEditingController.text = address.value;
    }
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return List.empty();
  }
}
