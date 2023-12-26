import 'package:flutter/material.dart';
import 'package:staika_app/presentation/components/base_view.dart';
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

    return searchMembersByPlatformUI(
      controller!,
      (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
    );
  }
}
