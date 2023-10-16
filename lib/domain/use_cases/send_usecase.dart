import 'dart:async';

import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_member_search_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 4:38 오후
class SendUseCase extends BaseUseCase {
  final RecentListImpl _impl = RecentListImpl();
  final GetSearchMemberRepositoryImpl _memberRepositoryImpl = GetSearchMemberRepositoryImpl();
  final FavoriteRepository _favoriteRepositoryImpl = FavoriteListRepositoryImpl();

  Future<List<SendModel>> getFavoriteList() async {
    final Completer<List<SendModel>> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();

    if (userId == null) {
      completer.complete([]);
    } else {
      getNetWorkHelper().execute<List<WalletMemberEntity>>((ct) => _favoriteRepositoryImpl.getFavoriteList(ct, userId), (item) {
        final List<SendModel> tempList = [];
        print(item.toString());
        item.asMap().forEach((index, value) {
          final SendModel model = SendModel(
            publicKey: value.address,
            userId: value.userId,
            favoritesName: value.favoritesName,
            email: value.email,
            favoritesId: value.id,
            nickname: value.nickname,
            profileImageUrl: value.profileImageUrl,
            whereType: WhereFromSelectMemberType.favorite,
            isFavorite: value.favoritesName.isNotEmpty,
            viewType: value.email.isEmpty && value.favoritesName.isEmpty ? 2 : 3,
            idx: index,
          );
          tempList.add(model);
        });
        completer.complete(tempList);
      }, error: (error) => completer.completeError(error), isOverLapCheck: false);
    }

    return completer.future;
  }

  Future<List<SendModel>> getRecentMember() {
    final Completer<List<SendModel>> completer = Completer();

    getNetWorkHelper().execute<List<WalletMemberEntity>>((ct) => _impl.getRecentList(ct), (item) {
      final List<SendModel> tempList = [];
      item.asMap().forEach((index, value) {
        final SendModel model = SendModel(
          publicKey: value.address,
          userId: value.userId,
          favoritesName: value.favoritesName,
          email: value.email,
          favoritesId: value.id,
          nickname: value.nickname,
          profileImageUrl: value.profileImageUrl,
          isFavorite: value.favoritesName.isNotEmpty,
          whereType: WhereFromSelectMemberType.recent,
          viewType: value.email.isEmpty ? 2 : 3,
          idx: index,
        );
        tempList.add(model);
      });
      completer.complete(tempList);
    }, error: (error) => completer.completeError(error));

    return completer.future;
  }

  Future<List<SendModel>> searchMember({String cursorAddress = "", String cursorNickname = "", required String keyWord, int size = 30, required bool isOverLapCheck}) {
    final Completer<List<SendModel>> completer = Completer();
    Map<String, dynamic> tempMap = {'cursor-address': cursorAddress, 'cursor-nickname': cursorNickname, "keyword": keyWord, "size": size};
    getNetWorkHelper().execute<List<WalletMemberEntity>>((ct) => _memberRepositoryImpl.searchMember(ct, tempMap), (item) {
      final List<SendModel> tempList = [];
      item.asMap().forEach((index, value) {
        final SendModel model = SendModel(
          publicKey: value.address,
          userId: value.userId,
          favoritesName: value.favoritesName,
          email: value.email,
          favoritesId: value.id,
          nickname: value.nickname,
          profileImageUrl: value.profileImageUrl,
          isFavorite: value.favoritesName.isNotEmpty,
          whereType: WhereFromSelectMemberType.memberSearch,
          viewType: 3,
          idx: index,
        );
        tempList.add(model);
      });
      completer.complete(tempList);
    }, error: (error) => completer.completeError(error), isOverLapCheck: isOverLapCheck);
    return completer.future;
  }

  Future<List<SendModel>> selectFavorite(List<SendModel> lists, SendModel item) async {
    final Completer<List<SendModel>> completer = Completer();

    ///API 통신 데이터 전송
    item.isFavorite
        ? _removeFavorite(item.favoritesId).then((value) {
            completer.complete(_chgFavoriteList(lists, item));
          }, onError: (message) => completer.completeError(message))
        : addFavorite(item.publicKey, _getFavoritesName(item)).then((value) {
            completer.complete(_chgFavoriteList(_chgFavoriteId(lists, value), item));
          }, onError: (message) => completer.completeError(message));

    return completer.future;
  }

  List<SendModel> _chgFavoriteId(List<SendModel> lists, WalletMemberEntity item) {
    return lists.map((e) {
      if (e.email == item.email && e.publicKey == item.address) {
        e.favoritesId = item.id;
        e.favoritesName = item.favoritesName;
      }
      return e;
    }).toList();
  }

  List<SendModel> _chgFavoriteList(List<SendModel> lists, SendModel item) {
    return lists.map((e) {
      if (e.publicKey == item.publicKey) {
        e.isFavorite = !item.isFavorite;
      }
      return e;
    }).toList();
  }

  String _getFavoritesName(SendModel item) {
    switch (item.whereType) {
      case WhereFromSelectMemberType.none:
        return '';
      case WhereFromSelectMemberType.memberSearch:
        return item.nickname;
      case WhereFromSelectMemberType.recent:
        return item.nickname.isEmpty ? '' : item.nickname;
      case WhereFromSelectMemberType.favorite:
        return item.favoritesName;
      case WhereFromSelectMemberType.address:
        return item.publicKey;
    }
  }

  Future<WalletMemberEntity> addFavorite(String address, String favoritesName) async {
    final Completer<WalletMemberEntity> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();
    final SendFavoriteModel model = SendFavoriteModel(userId: userId!, address: address, favoritesName: favoritesName);
    getNetWorkHelper().execute<WalletMemberEntity>((ct) => _favoriteRepositoryImpl.postFavorite(ct, userId, model), (value) {
      completer.complete(value);
    }, isShowProgress: true, isOverLapCheck: false, error: (error) => completer.completeError(error));
    return completer.future;
  }

  Future<void> _removeFavorite(int id) async {
    final Completer completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();

    getNetWorkHelper().execute((ct) => _favoriteRepositoryImpl.deleteFavorite(ct, userId!, id), (p0) {
      completer.complete();
    }, isShowProgress: true, isOverLapCheck: false, error: (error) => completer.completeError(error));
    return completer.future;
  }

  Future<WalletMemberEntity> editFavorite(int id, String address, String favoritesName) async {
    final Completer<WalletMemberEntity> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();
    final SendFavoriteModel model = SendFavoriteModel(userId: userId!, address: address, favoritesName: favoritesName);
    getNetWorkHelper()
        .execute<WalletMemberEntity>((ct) => _favoriteRepositoryImpl.patchFavorite(ct, userId, id, model), (value) => completer.complete(value), error: (error) => completer.completeError(error));
    return completer.future;
  }

  // Future<List<SendModel>> refreshFavouriteList(String address, String favoritesName) async {
  //   final Completer<List<SendModel>> completer = Completer();
  //   final SendFavoriteModel model = SendFavoriteModel(address: address, favoritesName: favoritesName);
  //
  //   getNetWorkHelper().syncExecute2<WalletMemberEntity, List<WalletMemberEntity>>((ct) => _favoriteRepositoryImpl.postFavorite(ct, model), (ct, a) => _favoriteRepositoryImpl.getFavoriteList(ct),
  //       (walletMember, walletMemberList) {
  //     final List<SendModel> tempList = [];
  //
  //     walletMemberList.asMap().forEach((index, value) {
  //       final SendModel model = SendModel(
  //         publicKey: value.publicKey,
  //         userId: value.userId,
  //         favoritesName: value.favoritesName,
  //         email: value.email,
  //         favoritesId: value.favoritesId,
  //         nickname: value.nickname,
  //         profileImageUrl: value.profileImageUrl,
  //         walletId: value.walletId,
  //         walletName: value.walletName,
  //         whereType: WhereFromSelectMemberType.favorite,
  //         isFavorite: value.favoritesName.isNotEmpty,
  //         viewType: value.email.isEmpty ? 2 : 3,
  //         idx: index,
  //       );
  //       tempList.add(model);
  //     });
  //
  //     completer.complete(tempList);
  //   }, error: (error) => completer.completeError(error));
  //   return completer.future;
  // }
}
