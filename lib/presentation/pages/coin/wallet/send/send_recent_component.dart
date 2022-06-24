import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_recent_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:32 오전
class SendRecentComponent extends StatelessWidget
    with SendListTileMixin {
  SendRecentComponent({Key? key})
      : super(key: key);


  @override
  Widget build(BuildContext context) {
    final logic = Get.put(SendRecentComponentController());
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: logic.recentList.length,
        itemBuilder: (context, index) =>
            getRecentWidget(logic.recentList[index], logic),
      )),
    );
  }
}
