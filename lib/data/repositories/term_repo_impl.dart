import 'package:dio/dio.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/repositories/term_repo.dart';

class TermGetRepositoryImpl extends BaseRepository implements TermGetRepository {
  @override
  BaseUrl baseUrl = BaseUrl.board;

  @override
  Future<List<BoardPostsEntity>> getFirstPosts({required CancelToken token, required String boardTypes, String status = 'ACTIVED'}) {
    final map = queriesMap;
    map['boardTypes'] = boardTypes;
    map['status'] = status;
    return getAPIClient().getFirstPosts(token, map);
  }
}

class TermPostRepositoryImpl extends BaseRepository implements TermPostRepository {
  @override
  BaseUrl baseUrl = BaseUrl.member;

  @override
  Future<TermsHistoryEntity> postTerms({required CancelToken cancelToken, required String userId, required List<TermsHistoryModel> termsHistoryList}) {
    return getAPIClient().postTerms(cancelToken, userId, termsHistoryList);
  }
}
