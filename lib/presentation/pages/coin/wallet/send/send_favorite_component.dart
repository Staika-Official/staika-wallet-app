import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_favorite_componet_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/21
/// Time: 10:11 오전
class SendFavoriteComponent extends StatelessWidget {
  final SendFavoriteComponentController logic = Get.put(SendFavoriteComponentController());
   SendFavoriteComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: logic.favoriteList.length,
        itemBuilder: (context, index) =>
            _getRecentWidget(logic.favoriteList[index]),
      )),
    );
  }
  Widget _getRecentWidget(SendRecentModel item) {
    switch (item.viewType) {
      case 1:
      case 2:
        return _addressWidget(item);
      case 3:
        return _emailTypeWidget(item);
      default:
        return Container();
    }
  }
  Widget _emailTypeWidget(SendRecentModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 11),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(item.profileImage),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.memberName),
                Text(item.memberEmail),
              ],
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(item.isFavorite
                        ? 'assets/images/ic_bookmark_on.png'
                        : 'assets/images/ic_bookmark_off.png'))),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => logic.selectFavorite(item),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addressWidget(SendRecentModel item) {
    bool isViewTypeOne = item.viewType == 1;
    return SizedBox(
      height: 45,
      child: Row(
        children: [
          Visibility(
            visible: isViewTypeOne,
            child: Container(
              margin: const EdgeInsets.only(right: 11),
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(item.profileImage))),
            ),
          ),
          Expanded(
            child: Text(
              item.address,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(item.isFavorite
                        ? 'assets/images/ic_bookmark_on.png'
                        : 'assets/images/ic_bookmark_off.png'))),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => logic.selectFavorite(item),
            ),
          ),
        ],
      ),
    );
  }

}
