import 'dart:async';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/data/repositories/terms_list_repo_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class TermsUseCase extends BaseUseCase{
  final GetTermsRepository _getTermsListRepository = GetTermsListRepoImpl();
  final PostTermsRepoImpl _postTermsRepository = PostTermsRepoImpl();

  Future<List<BoardPostsModel>> getTermsList({Function(String)? error}){
   final Completer<List<BoardPostsModel>> completer = Completer();
    helper.execute<List<BoardPostsEntity>>((cancelToken) => _getTermsListRepository.getTermsList(cancelToken: cancelToken), (list) {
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

  Future<bool> agreeJoinTerms(List<TermsHistoryModel> list, {Function(String)? error}) async{
    final Completer<bool> completer = Completer();
    String? id = await LocalSaveUseCase().loadUaaId();
    if(id == null){
      completer.complete(false);
    }else{
      helper.execute<TermsHistoryEntity>(
        (ct) => _postTermsRepository.postTerms(cancelToken: ct, userId: id, termsHistoryList: list),
        (result){
          completer.complete(result.effectedCount == list.length);
        }, error: error);
    }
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
