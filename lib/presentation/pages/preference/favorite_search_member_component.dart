import 'package:flutter/src/widgets/framework.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/search_member_mixin.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/manager/preference/favorite_search_member_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/09/02
/// Time: 1:40 오후
class FavoriteSearchMemberComponent extends BaseViewWidget<FavoriteSearchMemberController> with SearchMemberMixin , SendListTileMixin{
  FavoriteSearchMemberComponent({Key? key}) : super(key: key, controller: FavoriteSearchMemberController(), useDefaultContainer: false);

  @override
  void popUpToast(SendModel item) {
    // super.popUpToast(isFavorite);
    controller!.favoriteChangItem(item);
  }

  @override
  Widget buildChildWidget(FavoriteSearchMemberController? controller) {
    controller?.setFavoriteCallBack(popUpToast);
    return searchMemberUI(controller!, (errorMsg) => showSnackBar(contentText: errorMsg, bottom: 20),
            (context, index) => getRecentWidget(item: controller.friends[index],
                toastFunc: toast,
                imp: controller, onClick: () => controller.selectMember(controller.friends[index])));
  }

}
