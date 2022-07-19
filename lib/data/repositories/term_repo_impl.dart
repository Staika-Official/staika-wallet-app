import 'package:dio/dio.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/repositories/term_repo.dart';

class TermRepositoryImpl extends BaseRepository implements TermRepository {
  @override
  BaseUrl baseUrl = BaseUrl.board;

  @override
  Future<BoardPostsEntity> getTerm({required CancelToken token, required String boardType, String status = 'ACTIVED'}) async {
    final map = queriesMap;
    map['boardType'] = boardType;
    map['status'] = status;
    List<BoardPostsEntity> terms = await getAPIClient().getPosts(token, map);
    return terms.first;
  }
}
