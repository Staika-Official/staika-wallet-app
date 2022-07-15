import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_recent_component_controller.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_price_view.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:32 오전
class SendRecentComponent extends StatelessWidget with SendListTileMixin, BaseViewMixin {
  SendRecentComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SendRecentComponentController());
    baseViewMixinInit(context, controller);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Obx(
        () => Stack(
          children: [
            ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: controller.recentList.length,
              itemBuilder: (context, index) => getRecentWidget(
                  item: controller.recentList[index],
                  imp: controller,
                  onClick: controller.selectFavorite(controller.recentList[index])),
            ),
            Visibility(
              visible: controller.recentList.isEmpty,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Container(
                    width: 90,
                    height: 90,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.only(top: 70),
                    child: Image.asset('assets/images/ic_recent.png'),
                  ),
                  const Center(
                    child: Text(
                      '최근목록이 없습니다.',
                      style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 165, 165, 165)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
