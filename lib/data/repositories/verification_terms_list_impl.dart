import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';

import 'package:staika_app/domain/repositories/verification_terms_list_repo.dart';
import 'package:dio/dio.dart';

class VerificationTermsListImpl implements TermsListRepository {
  @override
  Future<List<BoardPostsEntity>> getTermsList() async {
    return [];
  }
}
