import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/repositories/board_post_impl.dart';
import 'package:staika_app/data/repositories/term_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class TermsUseCase extends BaseUseCase {
  final BoardPostRepositoryImpl _boardPostRepositoryImpl = BoardPostRepositoryImpl();
  final TermPostRepositoryImpl _termPostRepositoryImpl = TermPostRepositoryImpl();
  final WalletRepository _walletRepository = WalletRepositoryImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<List<BoardPostsModel>> getTermsList({required String boardTypes, Function(Map error)? errorCallback}) {
    final Completer<List<BoardPostsModel>> completer = Completer();
    String lang = Get.locale!.languageCode;

    getNetWorkHelper().execute<List<BoardPostsEntity>>(
      (cancelToken) => _boardPostRepositoryImpl.getPosts(token: cancelToken, boardTypes: boardTypes, lang: lang),
      (list) {
        return completer.complete(list.map((e) {
          BoardPostsModel post = BoardPostsModel.fromJson(e.toJson());
          post.isRequired = e.meta != 'selection';
          return post;
        }).toList());
      },
      errorCallback: errorCallback,
    );
    return completer.future;
  }

  Future<bool> agreeJoinTerms(List<TermsHistoryModel> list, {Function(Map error)? errorCallback}) async {
    final Completer<bool> completer = Completer();
    String? id = await LocalSaveUseCase().loadUaaId();
    if (id == null) {
      completer.complete(false);
    } else {
      getNetWorkHelper().execute<TermsHistoryEntity>(
        (ct) => _termPostRepositoryImpl.postTerms(cancelToken: ct, userId: id, termsHistoryList: list),
        (result) {
          completer.complete(result.effectedCount == list.length);
        },
        errorCallback: errorCallback,
      );
    }
    return completer.future;
  }

  List<BoardPostsModel> checkTerm({required List<BoardPostsModel> list, required BoardPostsModel selectTerm}) {
    return list.map((termItem) {
      if (termItem == selectTerm) {
        termItem.isChecked = !selectTerm.isChecked;
      }
      return termItem;
    }).toList();
  }

  List<BoardPostsModel> checkAll({required List<BoardPostsModel> list, required bool allAgreed}) {
    return list.map((termItem) {
      termItem.isChecked = !allAgreed;
      return termItem;
    }).toList();
  }

  Future<bool> checkHasWallet(String userId) async {
    Completer<bool> completer = Completer();
    getNetWorkHelper().execute<WalletEntity>((ct) => _walletRepository.getWallet(ct, userId), (WalletEntity model) async {
      await _localSaveUseCase.saveSecretKey(value: model.secretKey);
      await _localSaveUseCase.savePublicKey(value: model.publicKey);
      completer.complete(true);
    }, errorCallback: (error) {
      completer.complete(false);
    });

    return completer.future;
  }
}
