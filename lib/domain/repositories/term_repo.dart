import 'package:dio/dio.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';

abstract class TermRepository {
  Future<BoardPostsEntity> getTerm({required CancelToken token, required List<String> boardTypes, required String status});
}
