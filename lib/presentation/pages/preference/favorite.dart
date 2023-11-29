import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/mixin/send_list_tile_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/preference/favorite_controller.dart';

class Favourite extends BaseViewWidget<FavoriteController> with SendListTileMixin {
  Favourite({Key? key}) : super(key: key, controller: FavoriteController());

  @override
  Widget setAppbarTitleChildWidget(FavoriteController? controller) {
    return Text(
      Lang.current.favourite,
      style: const TextStyle(
        color: Colors.black,
        height: 18 / 16,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
    );
  }

  @override
  Widget setAppbarTrailingChildWidget(FavoriteController? controller) {
    return InkWell(
      // onTap: () => showAddFavourite(controller!),
      onTap: () => controller!.addFavoriteView(getContext()),
      child: Row(
        children: [
          const SizedBox(
            height: 24,
            width: 24,
            child: Icon(
              Icons.add,
              size: 12,
              color: Color(0xff7b7b7b),
            ),
          ),
          Text(
            Lang.current.add,
            style: const TextStyle(
              color: Color(0xff7b7b7b),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.5,
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget buildChildWidget(FavoriteController? controller) {
    // controller?.setFavoriteCallBack(popUpToast);
    return Obx(
      () => Stack(
        children: <Widget>[
          ListView.builder(
            physics: const ClampingScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: controller!.friends.length,
            itemBuilder: (context, index) => getRecentWidget(
              item: controller.friends[index],
              imp: controller,
              onClick: () => controller.selectMember(controller.friends[index]),
            ),
          ),
          Visibility(
            visible: controller.friends.isEmpty,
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
                  child: Text(
                    Lang.current.add_address_to_favourite,
                    style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 165, 165, 165)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
