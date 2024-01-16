import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/confirm_selection_dialog.dart';
import 'package:staika_app/presentation/components/mixin/search_member_mixin.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_member_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 6:49 오후
class SendMemberComponent extends BaseViewWidget<SendMemberComponentController> with SearchMemberMixin, SendListTileMixin {
  SendMemberComponent({Key? key}) : super(key: key, controller: SendMemberComponentController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(SendMemberComponentController? controller) {
    // return searchMemberUI(
    //   controller!,
    //   (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
    //   (context, index) => getRecentWidget(
    //     item: controller.friends[index],
    //     imp: controller,
    //     onClick: () => controller.selectMember(controller.friends[index]),
    //   ),
    // );

    controller!.addStreamSubscription('isTrigger', controller.isShowConfirmSelection.listen((isTrue) {
      if (isTrue) {
        double height = getContext().size!.height * 0.9;
        showBottom(
          isDismissible: false,
          enableDrag: false,
          height: height,
          contentsWidget: showConfirmSelectionDialog(
            selectedSendModel: controller.selectedSendModel.value,
            platformName: controller.getClientName(controller.selectedSendModel.value!.platform!),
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

    return searchMembersByPlatformUI(
      controller!,
      (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
    );
  }
}
