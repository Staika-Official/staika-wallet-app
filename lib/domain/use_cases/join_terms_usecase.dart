import 'dart:async';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/repositories/join_terms_list_repo_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class JoinTermsUseCase {
  final TermsListRepository _termsListRepository = JoinTermsListRepoImpl();
  late NetworkDataHelper _networkDataHelper;

  setNetworkDataHelper(NetworkDataHelper networkDataHelper) {
    _networkDataHelper = networkDataHelper;
  }

  Future<List<BoardPostsModel>> getTermsList({Function(String)? error}) async{
   final Completer<List<BoardPostsModel>> completer = Completer();
    _networkDataHelper.execute<List<BoardPostsEntity>>((cancelToken) => _termsListRepository.getTermsList(cancelToken: cancelToken), (list) {
      return completer.complete(list.map((e) {
        return BoardPostsModel(id: e.id, boardType: e.boardType, status: e.status, title: e.title,
            writerName: e.writerName, email: e.email, content: e.content, readAllow: e.readAllow, meta: e.meta,
            reserved: e.reserved, attach: e.attach, readCount: e.readCount, commentCount: e.commentCount, ip: e.ip,
            showStartDate: e.showStartDate, showEndDate: e.showEndDate, createdId: e.createdId, createdBy: e.createdBy,
            createdDate: e.createdDate, lastModifiedBy: e.lastModifiedBy, lastModifiedDate: e.lastModifiedDate,
            isRequired:  e.meta != 'selection');
      }).toList());
    } , error: error);
    return completer.future;
  }

  List<BoardPostsModel> checkTerm({required List<BoardPostsModel> list ,required BoardPostsModel selectTerm}) {
    return list.map((termItem) {
      if (termItem == selectTerm) {
        termItem.isChecked =! selectTerm.isChecked;
      }
      return termItem;
    }).toList();
  }

  List<BoardPostsModel> checkAll({required List<BoardPostsModel> list ,required bool allAgreed } ) {
    return list.map((termItem) {
      termItem.isChecked =! allAgreed;
      return termItem;
    }).toList();

  }
}
