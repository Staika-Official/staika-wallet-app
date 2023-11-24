import 'package:dio/dio.dart';
import 'package:staika_app/data/models/terms_history_item_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';

abstract class TermGetRepository {
  Future<BoardPostsEntity> getPostById({required CancelToken token, required String id});
}

abstract class TermPostRepository {
  Future<TermsHistoryEntity> postTerms({required CancelToken cancelToken, required String userId, required List<TermsHistoryModel> termsHistoryList});
  Future<List<TermsHistoryItemModel>> getTermsHistory({required CancelToken cancelToken, required String userId});
}
