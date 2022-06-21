import 'package:get/get.dart';
import 'package:staika_app/data/models/term_list_item_model.dart';
import 'package:staika_app/data/repositories/join_terms_list_repo_impl.dart';
import 'package:staika_app/domain/repositories/terms_list_repo.dart';
import 'package:staika_app/domain/use_cases/join_terms_usecase.dart';

class JoinTermController extends GetxController{
  final JoinTermsUseCase _joinTermsUseCase = JoinTermsUseCase();
  final RxBool allAgreed = false.obs;
  final RxList<TermListItem> terms = List<TermListItem>.empty().obs;

  @override
  void onReady() {
    _getTermsList();
  }

  _getTermsList() async{
    final List<TermListItem> items = await _joinTermsUseCase.getTermsList();
    await Future.delayed(Duration(seconds: 1));
    terms.value = items;
  }

  void checkTerm(TermListItem term) {
    terms.value = terms.map((termItem) {
      if (termItem == term) {
        termItem = term.copyWith(isChecked: !term.isChecked);
      }
      return termItem;
    }).toList();

    if (terms.every((term) => term.isChecked)) {
      allAgreed.value = true;
    } else {
      allAgreed.value = false;
    }
  }

  void checkAll() {
    terms.value = terms.map((termItem) => termItem.copyWith(isChecked: !allAgreed.value)).toList();
    allAgreed.value = !allAgreed.value;
  }
}