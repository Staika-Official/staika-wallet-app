import 'package:dio/dio.dart';
import 'package:staika_app/data/models/terms_history_item_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/repositories/term_repo.dart';

class TermGetRepositoryImpl extends BaseRepository implements TermGetRepository {
  @override
  BaseUrl baseUrl = BaseUrl.board;

  @override
  Future<BoardPostsEntity> getPostById({required CancelToken token, required String id}) {
    return getAPIClient().getPostById(token, 'wallet', id);
  }
}

class TermPostRepositoryImpl extends BaseRepository implements TermPostRepository {
  @override
  BaseUrl baseUrl = BaseUrl.member;

  @override
  Future<TermsHistoryEntity> postTerms({required CancelToken cancelToken, required String userId, required List<TermsHistoryModel> termsHistoryList}) {
    return getAPIClient().postTerms(cancelToken, userId, termsHistoryList);
  }

  @override
  Future<List<TermsHistoryItemModel>> getTermsHistory({required CancelToken cancelToken, required String userId}) {
    return getAPIClient().getTermsHistory(cancelToken, userId);
  }
}
