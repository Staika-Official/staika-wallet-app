import 'package:staika_app/data/models/term_list_item_model.dart';
import 'package:staika_app/data/repositories/join_terms_list_repo_impl.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';

class JoinTermsUseCase{
  final TermsListRepository _termsListRepository = JoinTermsListRepoImpl();

  Future<List<TermListItem>> getTermsList() async{
    return await _termsListRepository.getTermsList();
  }
}