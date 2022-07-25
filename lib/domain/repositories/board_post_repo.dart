import 'package:dio/dio.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';

abstract class BoardPostRepository {
  Future<List<BoardPostsEntity>> getPosts({required CancelToken token, required List<String> boardTypes, required String status});
}
