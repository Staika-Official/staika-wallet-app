import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_model.dart';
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
    bool hideTrailingWidget = false,
  }) {
    switch (item.viewType) {
      case 1:
      case 2:
        return _addressWidget(item, imp, onClick, hideTrailingWidget);
      case 3:
        return _emailTypeWidget(item, imp, onClick, hideTrailingWidget);
      default:
        return Container();
    }
  }

  Widget _emailTypeWidget(
    SendModel item,
    SelectFavoriteImp imp,
    GestureTapCallback? onClick,
    bool hideTrailingWidget,
  ) {
    return ListTile(
      leading: _getProfileImageAsset(item.profileImageUrl),
      title: Container(
        margin: const EdgeInsets.only(left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.whereType == WhereFromSelectMemberType.favorite ? item.favoritesName : item.nickname,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              '${item.publicKey.substring(0, 6)}...${item.publicKey.substring(item.publicKey.length - 6)}',
            ),
          ],
        ),
      ),
      trailing: hideTrailingWidget
          ? const SizedBox(
              width: 0,
              height: 0,
            )
          : Container(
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
    return SizedBox(
      width: 36,
      height: 36,
      child: CircleAvatar(
        radius: 36,
        backgroundColor: Colors.white,
        foregroundImage: imageName.isNotEmpty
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
    bool hideTrailingWidget,
  ) {
    return ListTile(
      leading: _getProfileImageAsset(item.profileImageUrl),
      title: Text(
        item.publicKey,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: hideTrailingWidget
          ? const SizedBox(
              width: 0,
              height: 0,
            )
          : Container(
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
