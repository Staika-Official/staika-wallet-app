import 'dart:async';

import 'package:staika_app/data/models/term_list_item_model.dart';
import 'package:staika_app/data/repositories/join_terms_list_repo_impl.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class JoinTermsUseCase{
  final TermsListRepository _termsListRepository = JoinTermsListRepoImpl();
  late NetworkDataHelper _networkDataHelper;
  setNetworkDataHelper(NetworkDataHelper networkDataHelper) {
    _networkDataHelper = networkDataHelper;
  }

  Future<List<TermListItem>> getTermsList({Function(String)? error}) async{
    Completer<List<TermListItem>> completer = Completer();

    // _networkDataHelper.execute<List<TermListItem>>(_termsListRepository.getTermsList(), (list) => completer.complete(list), error: error);
    _networkDataHelper.execute<List<TermListItem>>((cancelToken) => _termsListRepository.getTermsList(), (list) => completer.complete(list), error: error);

    return completer.future;
  }
}
