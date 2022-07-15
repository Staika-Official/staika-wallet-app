import 'package:dio/dio.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';

abstract class TermsListRepository {
  Future<List<BoardPostsEntity>> getTermsList({required CancelToken cancelToken});
}
