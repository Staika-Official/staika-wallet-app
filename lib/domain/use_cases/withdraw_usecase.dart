import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/repositories/board_post_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/repositories/board_post_repo.dart';
import 'package:staika_app/domain/repositories/uaa_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class WithdrawUseCase extends BaseUseCase {
  final GetTokenRepository _tokenInfoRepository = TokenInfoRepositoryImpl();
  final BoardPostRepository _boardPostRepositoryImpl = BoardPostRepositoryImpl();
  final UaaAccountRepository _accountRepoImpl = UaaAccountRepoImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<List<TokenInfoModel>> getTokenList() async {
    final Completer<List<TokenInfoModel>> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().execute<List<TokenInfoModel>>(
      (cancelToken) => _tokenInfoRepository.getTokenList(cancelToken, userId!),
      (value) => completer.complete(value),
    );
    return completer.future;
  }

  Future<List<BoardPostsModel>> getWithdrawInfo() async {
    final Completer<List<BoardPostsModel>> completer = Completer();
    String lang = Get.locale!.languageCode;

    getNetWorkHelper().execute<List<BoardPostsEntity>>((cancelToken) => _boardPostRepositoryImpl.getPosts(token: cancelToken, boardTypes: "WITHDRAW", lang: lang), (terms) {
      List<BoardPostsModel> withdrawInfoList = terms.map((term) {
        BoardPostsModel model = BoardPostsModel.fromJson(term.toJson());
        model.isRequired = term.meta != 'selection';
        return model;
      }).toList();
      return completer.complete(withdrawInfoList);
    });
    return completer.future;
  }

  Future<void> withdrawAccount() async {
    final Completer<void> completer = Completer();
    final String? userId = await _localSaveUseCase.loadUaaId();
    getNetWorkHelper().execute((cancelToken) => _accountRepoImpl.withdrawAccount(cancelToken, userId!), (result) {
      completer.complete();
    }, errorCallback: (error) {
      completer.completeError(error);
    });
    return completer.future;
  }
}
