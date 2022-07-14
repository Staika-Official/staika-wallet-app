import 'package:flutter/material.dart';
import 'package:staika_app/data/models/send_base_favorite_model.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/23
/// Time: 5:29 오후
mixin SendListTileMixin {
  Widget getRecentWidget({
    required SendBaseFavoriteModel item,
    required SelectFavoriteImp imp,
    GestureTapCallback? onClick,
  }) {
    switch (item.viewType) {
      case 1:
      case 2:
        return _addressWidget(item, imp, onClick);
      case 3:
        return _emailTypeWidget(item, imp, onClick);
      default:
        return Container();
    }
  }

  Widget _emailTypeWidget(
    SendBaseFavoriteModel item,
    SelectFavoriteImp imp,
    GestureTapCallback? onClick,
  ) {
    return ListTile(
      leading: _getProfileImageAsset(item.profileImage),
      title: Container(
        margin: const EdgeInsets.only(left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.memberName),
            Text(item.memberEmail),
          ],
        ),
      ),
      trailing: Container(
        width: 20,
        height: 20,
        margin: const EdgeInsets.only(left: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              item.isFavorite ? 'assets/images/ic_bookmark_on.png' : 'assets/images/ic_bookmark_off.png',
            ),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => imp.selectFavorite(item),
        ),
      ),
      onTap: onClick,
    );
  }

  Widget _getProfileImageAsset(String imageName) {
    return ClipOval(
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              imageName.isEmpty ? 'assets/images/img_default_friends.png' : imageName,
            ),
          ),
        ),
      ),
    );
  }

  Widget _addressWidget(SendBaseFavoriteModel item, SelectFavoriteImp imp, GestureTapCallback? onClick) {
    return ListTile(
      leading: _getProfileImageAsset(item.profileImage),
      title: Text(
        item.address,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Container(
        width: 20,
        height: 20,
        margin: const EdgeInsets.only(left: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              item.isFavorite ? 'assets/images/ic_bookmark_on.png' : 'assets/images/ic_bookmark_off.png',
            ),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => imp.selectFavorite(item),
        ),
      ),
      onTap: onClick,
    );
  }
}
