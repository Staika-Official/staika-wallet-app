import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/confirm_selection_dialog.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_favorite_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 10:11 오전
class SendFavoriteComponent extends BaseViewWidget<SendFavoriteComponentController> with SendListTileMixin {
  SendFavoriteComponent({Key? key}) : super(key: key, controller: SendFavoriteComponentController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(SendFavoriteComponentController? controller) {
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
          children: <Widget>[
            ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: controller.favoriteList.length,
              itemBuilder: (context, index) => getRecentWidget(item: controller.favoriteList[index], imp: controller, onClick: () => controller.selectMember(controller.favoriteList[index])),
            ),
            Visibility(
              visible: controller.favoriteList.isEmpty,
              child: Column(
                children: <Widget>[
                  Container(
                    width: 90,
                    height: 90,
                    alignment: Alignment.center,
                    margin: const EdgeInsets.only(top: 70),
                    child: Image.asset('assets/images/ic_bookmark.png'),
                  ),
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: getContext().width / 2),
                      child: Text(
                        Lang.current.add_address_to_favourite,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color.fromARGB(255, 165, 165, 165),
                        ),
                      ),
                    ),
                  ),
                  // Container(
                  //   margin: const EdgeInsets.only(top: 30),
                  //   width: 127,
                  //   height: 48,
                  //   child: ElevatedButton(style: ElevatedButton.styleFrom(
                  //     elevation: 0,
                  //     minimumSize: const Size(0, 55),
                  //     primary: const Color.fromARGB(255, 244, 244, 244),
                  //   ),onPressed: ()=>{}, child: cons
                  //   t Text('즐겨찾기 등록',style: TextStyle(color:  Color.fromARGB(255, 123, 123, 123)),),
                  //   ),
                  // )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
