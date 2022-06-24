import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_favorite_componet_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_price_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 10:11 오전
class SendFavoriteComponent extends StatelessWidget with SendListTileMixin {
  SendFavoriteComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final logic = Get.put(SendFavoriteComponentController());
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.vertical,
          itemCount: logic.favoriteList.length,
          itemBuilder: (context, index) => getRecentWidget(
              item: logic.favoriteList[index],
              imp: logic,
              onClick: () => Get.to(() => SendPriceView())),
        ),
      ),
    );
  }
}
