import 'package:get/get.dart';
import 'package:staika_app/data/models/term_list_item_model.dart';
import 'package:staika_app/domain/use_cases/join_terms_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class JoinTermController extends GetxController with NetworkState{
  final JoinTermsUseCase _joinTermsUseCase = JoinTermsUseCase();
  final RxBool allAgreed = false.obs;
  final RxList<TermListItem> terms = List<TermListItem>.empty().obs;

  @override
  void onInit() {
    super.onInit();
    _joinTermsUseCase.setNetworkDataHelper(getNetworkDataHelper());
  }

  @override
  void onReady() async {
    terms.value = await _joinTermsUseCase.getTermsList();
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