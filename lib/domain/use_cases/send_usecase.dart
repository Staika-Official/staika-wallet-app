import 'dart:async';

import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/patch_favorite_model.dart';
import 'package:staika_app/data/models/platform_users_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_member_model.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 4:38 오후
class SendUseCase extends BaseUseCase {
  final RecentUserImpl _recentUserImpl = RecentUserImpl();
  final SearchMemberRepositoryImpl _searchMemberRepositoryImpl = SearchMemberRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepoImpl = UaaAccountRepoImpl();
  final FavoriteRepository _favoriteRepositoryImpl = FavoriteListRepositoryImpl();
  final WalletRepository _walletRepositoryImpl = WalletRepositoryImpl();

  Future<List<SendModel>> getFavoriteList() async {
    final Completer<List<SendModel>> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();

    if (userId == null) {
      completer.complete([]);
    } else {
      getNetWorkHelper().execute<List<WalletMemberModel>>((ct) => _favoriteRepositoryImpl.getFavoriteList(ct, userId), (item) {
        final List<SendModel> tempList = [];
        item.asMap().forEach((index, value) {
          final SendModel model = SendModel(
            publicKey: value.address!,
            favoriteName: value.favoriteName,
            email: value.email!,
            favoriteId: value.favoriteId,
            nickname: value.nickname!,
            profileImageUrl: value.profileImageUrl!,
            whereType: WhereFromSelectMemberType.favorite,
            isFavorite: value.favoriteId != null,
            viewType: value.email!.isEmpty && value.favoriteId != null ? 2 : 3,
            idx: index,
          );
          tempList.add(model);
        });
        completer.complete(tempList);
      }, errorCallback: (error) => completer.completeError(error['errorMessage']), isOverLapCheck: false);
    }

    return completer.future;
  }

  Future<List<SendModel>> getRecentMember() async {
    final Completer<List<SendModel>> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();

    getNetWorkHelper().execute<List<WalletMemberModel>>(
      (ct) => _recentUserImpl.getRecentUser(ct, userId!),
      (memberList) {
        final List<SendModel> tempList = [];
        memberList.asMap().forEach((index, member) {
          final SendModel model = SendModel(
            publicKey: member.address!,
            favoriteName: member.favoriteName,
            email: member.email!,
            favoriteId: member.favoriteId,
            nickname: member.nickname!,
            profileImageUrl: member.profileImageUrl!,
            isFavorite: member.favoriteId != null,
            whereType: WhereFromSelectMemberType.memberSearch,
            viewType: 3,
            idx: index,
          );
          tempList.add(model);
        });
        completer.complete(tempList);
      },
      errorCallback: (error) => completer.completeError(error['errorMessage']),
    );

    return completer.future;
  }

  Future<List<SendModel>> searchMemberByNickname({required String nickname, required bool isOverLapCheck}) {
    final Completer<List<SendModel>> completer = Completer();
    getNetWorkHelper().execute<List<WalletMemberModel>>((ct) => _searchMemberRepositoryImpl.searchMemberByNickname(ct, nickname), (memberList) {
      final List<SendModel> tempList = [];
      memberList.asMap().forEach((index, member) {
        final SendModel model = SendModel(
          publicKey: member.address!,
          favoriteName: member.favoriteName,
          email: member.email!,
          favoriteId: member.favoriteId,
          nickname: member.nickname!,
          profileImageUrl: member.profileImageUrl!,
          isFavorite: member.favoriteId != null,
          whereType: WhereFromSelectMemberType.memberSearch,
          viewType: 3,
          idx: index,
        );
        tempList.add(model);
      });
      completer.complete(tempList);
    }, errorCallback: (error) => completer.completeError(error['errorMessage']), isOverLapCheck: isOverLapCheck);
    return completer.future;
  }

  Future<List<PlatformUsersModel>> searchNickname({required String nickname, required bool isOverLapCheck}) {
    final Completer<List<PlatformUsersModel>> completer = Completer();
    getNetWorkHelper().execute<List<PlatformUsersModel>>((ct) => _uaaAccountRepoImpl.searchNickname(ct, nickname), (memberList) {
      final List<PlatformUsersModel> tempList = [];
      // memberList.asMap().forEach((index, member) {
      //   final SendModel model = SendModel(
      //     email: member.email,
      //     nickname: member.nickname!,
      //     profileImageUrl: member.profileImageUrl!,
      //     whereType: WhereFromSelectMemberType.memberSearch,
      //     viewType: 3,
      //     idx: index,
      //   );
      //   tempList.add(model);
      // });
      completer.complete(memberList);
    }, errorCallback: (error) => completer.completeError(error['errorMessage']), isOverLapCheck: isOverLapCheck);
    return completer.future;
  }

  Future<WalletEntity> getAddress(String userId) {
    final Completer<WalletEntity> completer = Completer();
    getNetWorkHelper().execute<WalletEntity>((ct) => _walletRepositoryImpl.getAddress(ct, userId), (wallet) {
      print(wallet.toJson());
      completer.complete(wallet);
    }, errorCallback: (error) => completer.completeError(error['errorMessage']), isOverLapCheck: true);

    return completer.future;
  }

  Future<List<SendModel>> selectFavorite(List<SendModel> lists, SendModel item) async {
    final Completer<List<SendModel>> completer = Completer();

    ///API 통신 데이터 전송
    item.isFavorite
        ? _removeFavorite(item.favoriteId!).then((value) {
            completer.complete(_chgFavoriteList(lists, item));
          }, onError: (message) => completer.completeError(message))
        : addFavorite(item.publicKey, _getFavoritesName(item)).then((value) {
            completer.complete(_chgFavoriteList(_chgFavoriteId(lists, value), item));
          }, onError: (message) => completer.completeError(message));

    return completer.future;
  }

  List<SendModel> _chgFavoriteId(List<SendModel> lists, WalletMemberModel item) {
    return lists.map((e) {
      if (e.email == item.email && e.publicKey == item.address) {
        e.favoriteId = item.favoriteId!;
        e.favoriteName = item.favoriteName!;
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
        return item.favoriteName!;
      case WhereFromSelectMemberType.address:
        return item.publicKey;
    }
  }

  Future<WalletMemberModel> addFavorite(String address, String favoritesName) async {
    final Completer<WalletMemberModel> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();
    final SendFavoriteModel model = SendFavoriteModel(userId: userId!, address: address, favoriteName: favoritesName);
    getNetWorkHelper().execute<WalletMemberModel>((ct) => _favoriteRepositoryImpl.postFavorite(ct, userId, model), (value) {
      completer.complete(value);
    }, isShowProgress: true, isOverLapCheck: false, errorCallback: (error) => completer.completeError(error['errorMessage']));
    return completer.future;
  }

  Future<void> _removeFavorite(int id) async {
    final Completer completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();

    getNetWorkHelper().execute((ct) => _favoriteRepositoryImpl.deleteFavorite(ct, userId!, id), (p0) {
      completer.complete();
    }, isShowProgress: true, isOverLapCheck: false, errorCallback: (error) => completer.completeError(error['errorMessage']));
    return completer.future;
  }

  Future<WalletMemberModel> editFavorite(int id, String address, String favoritesName) async {
    final Completer<WalletMemberModel> completer = Completer();
    String? userId = await LocalSaveUseCase().loadUaaId();
    final PatchFavoriteModel model = PatchFavoriteModel(favoriteId: id.toString(), address: address, favoriteName: favoritesName);
    getNetWorkHelper().execute<WalletMemberModel>((ct) => _favoriteRepositoryImpl.patchFavorite(ct, userId!, id, model), (value) => completer.complete(value),
        errorCallback: (error) => completer.completeError(error['errorMessage']));
    return completer.future;
  }
}
