import 'package:staika_app/data/models/board_request_model.dart';
import 'package:staika_app/data/repositories/base_repository_jmpl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';


class JoinTermsListRepoImpl extends BaseRepository implements TermsListRepository {
  @override
  BaseUrl baseUrl = BaseUrl.board;

  @override
  Future<List<BoardPostsEntity>> getTermsList() async {
    BoardRequestModel model = BoardRequestModel(boardType: 'TERMS',status: 'ACTIVED');
    final map = queriesMap;
    map['boardType'] = 'TERMS';
    map['status'] = 'ACTIVED';

    return getAPIClient().getPosts(map);
  }

}
