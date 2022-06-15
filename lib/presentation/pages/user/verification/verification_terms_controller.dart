import 'package:get/get.dart';
import 'package:staika_app/data/models/term_list_item_model.dart';
import 'package:staika_app/data/repositories/verification_terms_list_impl.dart';

class VerificationTermsController extends GetxController {
  final VerificationTermsListImpl _im = VerificationTermsListImpl();
  final RxBool allAgreed = false.obs;
  final RxList<TermListItem> terms = List<TermListItem>.empty().obs;

  void getTermsList() async {
    final List<TermListItem> items = await _im.getTermsList();
    terms.value = items;
  }

  void checkTerm(TermListItem term) {
    //TODO. use case 로 뺄것
    terms.value = terms.map((termItem) {
      if (termItem == term) {
        termItem = term.copyWith(isChecked: !term.isChecked);
      }
      return termItem;
    }).toList();

    //TODO. 아래는 따로 별개의 메소드로 뺄것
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
