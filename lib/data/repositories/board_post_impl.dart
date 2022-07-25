import 'package:dio/dio.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/repositories/board_post_repo.dart';

class BoardPostRepositoryImpl extends BaseRepository implements BoardPostRepository {
  @override
  BaseUrl baseUrl = BaseUrl.board;

  @override
  Future<List<BoardPostsEntity>> getPosts({required CancelToken token, required List<String> boardTypes, String status = 'ACTIVED'}) async {
    final map = queriesMap;
    map['status'] = status;
    return await getAPIClient().getPosts(token, boardTypes, map);
  }
}
