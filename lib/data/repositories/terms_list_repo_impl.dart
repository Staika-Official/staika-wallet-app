import 'package:dio/dio.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';

class GetTermsListRepoImpl extends BaseRepository implements GetTermsRepository {
  @override
  BaseUrl baseUrl = BaseUrl.board;

  @override
  Future<List<BoardPostsEntity>> getTermsList({required CancelToken cancelToken}) async {
    final map = queriesMap;
    map['boardType'] = 'TERMS';
    map['status'] = 'ACTIVED';

    return getAPIClient().getPosts(cancelToken,map);
  }
}

class PostTermsRepoImpl extends BaseRepository implements PostTermsRepository{
  @override
  BaseUrl baseUrl = BaseUrl.member;

  @override
  Future<TermsHistoryEntity> postTerms({required CancelToken cancelToken, required String userId, required List<TermsHistoryModel> termsHistoryList}) {
    return getAPIClient().postTerms(cancelToken, userId, termsHistoryList);
  }

}