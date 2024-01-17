import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/confirm_selection_dialog.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_recent_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:32 오전
class SendRecentComponent extends BaseViewWidget<SendRecentComponentController> with SendListTileMixin {
  SendRecentComponent({Key? key}) : super(key: key, controller: SendRecentComponentController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(SendRecentComponentController? controller) {
    controller!;

    controller.addStreamSubscription('isTrigger', controller.isShowConfirmSelection.listen((isTrue) {
      if (isTrue) {
        double height = getContext().size!.height * 0.9;
        showBottom(
          isDismissible: false,
          enableDrag: false,
          height: height,
          contentsWidget: showConfirmSelectionDialog(
            selectedSendModel: controller.selectedSendModel.value,
            onCancel: () {
              controller.isShowConfirmSelection.value = false;
              Get.back();
            },
            onConfirm: () {
              controller.isShowConfirmSelection.value = false;
              Get.back();
              controller.confirmSelection();
            },
          ),
        );
      }
    }));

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
                onClick: () => controller.selectMember(controller.recentList[index]),
              ),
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
                  Center(
                    child: Text(
                      Lang.current.no_recent_list,
                      style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 165, 165, 165)),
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
