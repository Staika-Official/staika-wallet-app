import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/send_model.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/10
/// Time: 5:50 오후
class SendAddressComponentController extends GetxController{
  final RxString address = RxString('');
  final TextEditingController textEditingController = TextEditingController();



  next() {
    final SendModel model = SendModel(publicKey: address.value);
    model.whereType = WhereFromSelectMemberType.address;
    RxEventBus.getInstance().postOneEvent(model);
    Get.toNamed(Routes.coinPrice);
  }

  getClipboardData() async{
    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);

    if(data != null && data.text != null){
      address.value = data.text!;
      textEditingController.text = address.value;
    }
  }
}