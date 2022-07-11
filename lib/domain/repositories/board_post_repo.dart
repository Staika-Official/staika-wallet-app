import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';

abstract class BoardPostRepository {
  Future<List<BoardPostsEntity>> getPosts({required String boardType, required String status});
}
