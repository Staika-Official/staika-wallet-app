import 'package:dio/dio.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';

abstract class GetTermsRepository {
  Future<List<BoardPostsEntity>> getTermsList({required CancelToken cancelToken});
}

abstract class PostTermsRepository{
  Future<TermsHistoryEntity> postTerms({required CancelToken cancelToken, required String userId, required List<TermsHistoryModel> termsHistoryList});
}