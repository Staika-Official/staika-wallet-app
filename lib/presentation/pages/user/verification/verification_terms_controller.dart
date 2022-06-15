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
    List<TermListItem> list = terms.map((TermListItem term) => term).toList();

    int index = terms.indexOf(term);
    list[index] = term.copyWith(isChecked: !term.isChecked);

    if (list.every((term) => term.isChecked)) {
      allAgreed.value = true;
    } else {
      allAgreed.value = false;
    }

    terms.value = list;
  }

  void checkAll() {
    List<TermListItem> list = terms.map((TermListItem term) => term).toList();

    if (allAgreed.value) {
      terms.asMap().forEach((index, term) {
        list[index] = term.copyWith(isChecked: false);
      });
    } else {
      terms.asMap().forEach((index, term) {
        list[index] = term.copyWith(isChecked: true);
      });
    }
    terms.value = list;
    allAgreed.value = !allAgreed.value;
  }
}
