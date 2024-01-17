import 'package:flutter/material.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/search_member_mixin.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/preference/favorite_search_member_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 1:40 오후
class FavoriteSearchMemberComponent extends BaseViewWidget<FavoriteSearchMemberController> with SearchMemberMixin, SendListTileMixin {
  FavoriteSearchMemberComponent({Key? key}) : super(key: key, controller: FavoriteSearchMemberController(), useDefaultContainer: false);

  @override
  Widget buildChildWidget(FavoriteSearchMemberController? controller) {
    // return searchMemberUI(controller!, (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
    //     (context, index) => getRecentWidget(item: controller.friends[index], imp: controller, onClick: () => controller.selectMember(controller.friends[index])));

    return searchMembersByPlatformUI(
      controller!,
      (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
    );
  }
}
