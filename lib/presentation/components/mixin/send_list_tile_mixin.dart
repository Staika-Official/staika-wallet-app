import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/presentation/components/text_with_midellipsis.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/23
/// Time: 5:29 오후
mixin SendListTileMixin {

  Widget getRecentWidget({
    required SendModel item,
    required SelectFavoriteImp imp,
    GestureTapCallback? onClick,
    Function({required String msg})? toast,
  }) {
    switch (item.viewType) {
      case 1:
      case 2:
        return _addressWidget(item, imp, onClick, toast);
      case 3:
        return _emailTypeWidget(item, imp, onClick, toast);
      default:
        return Container();
    }
  }

  Widget _emailTypeWidget(
    SendModel item,
    SelectFavoriteImp imp,
    GestureTapCallback? onClick,
    Function({required String msg})? toast,
  ) {
    return ListTile(
      leading: _getProfileImageAsset(item.profileImageUrl),
      horizontalTitleGap: 0,
      visualDensity: const VisualDensity(horizontal: 0),
      title: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.whereType == WhereFromSelectMemberType.favorite || item.whereType == WhereFromSelectMemberType.recent ? item.favoritesName : item.nickname,
              overflow: TextOverflow.ellipsis,
            ),
            TextWithMidEllipsis(
              textAlign: TextAlign.start,
              item.publicKey,
            ),
          ],
        ),
      ),
      trailing: SizedBox(
        width: 30,
        height: 30,
        // margin: const EdgeInsets.only(left: 20),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => imp.selectFavorite(item, toast: toast),
          child: SizedBox(
            width: 30,
            height: 30,
            child: Image.asset(
              item.isFavorite ? 'assets/images/ic_bookmark_on.png' : 'assets/images/ic_bookmark_off.png',
            ),
          ),
        ),
      ),
      onTap: onClick,
    );
  }

  Widget _getProfileImageAsset(String imageName) {
    return SizedBox(
      width: 36,
      height: 36,
      child: CircleAvatar(
        radius: 36,
        backgroundColor: Colors.white,
        foregroundImage: imageName.isNotEmpty && imageName.startsWith('http')
            ? CachedNetworkImageProvider(
                imageName,
              )
            : const AssetImage(
                'assets/images/img_default_friends.png',
              ) as ImageProvider,
      ),
    );
  }

  Widget _addressWidget(
    SendModel item,
    SelectFavoriteImp imp,
    GestureTapCallback? onClick,
    Function({required String msg})? toast,
  ) {
    return ListTile(
      leading: _getProfileImageAsset(item.profileImageUrl),
      horizontalTitleGap: 0,
      visualDensity: const VisualDensity(horizontal: 0),
      title: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: TextWithMidEllipsis(
          item.publicKey,
        ),
      ),
      trailing: Container(
        width: 30,
        height: 30,
        // margin: const EdgeInsets.only(left: 20),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () =>  imp.selectFavorite(item, toast: toast),
          child: SizedBox(
            width: 30,
            height: 30,
            child: Image.asset(
              item.isFavorite ? 'assets/images/ic_bookmark_on.png' : 'assets/images/ic_bookmark_off.png',
            ),
          ),
        ),
      ),
      onTap: onClick,
    );
  }

}
