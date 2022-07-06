import 'package:get/get.dart';
import 'package:staika_app/data/repositories/verification_terms_list_impl.dart';
import 'package:staika_app/domain/entity/board_posts_entity.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class VerificationTermsController extends GetxController with NetworkState {
  final VerificationTermsListImpl _im = VerificationTermsListImpl();
  final RxBool allAgreed = false.obs;
  final RxList<BoardPostsEntity> terms = List<BoardPostsEntity>.empty().obs;

  @override
  void onReady() {
    getTermsList();
    super.onReady();
  }

  void getTermsList() async {
    getNetworkDataHelper().execute<List<BoardPostsEntity>>((cancelToken) =>_im.getTermsList(), (termsList) {
      terms.value = termsList;
    });
  }

  void checkTerm(BoardPostsEntity term) {
    //TODO. use case 로 뺄것
    terms.value = terms.map((termItem) {
      if (termItem == term) {
        // termItem = term.copyWith(isChecked: !term.isChecked);
      }
      return termItem;
    }).toList();

    //TODO. 아래는 따로 별개의 메소드로 뺄것
    // if (terms.every((term) => term.isChecked)) {
    //   allAgreed.value = true;
    // } else {
    //   allAgreed.value = false;
    // }
  }

  void checkAll() {
    // terms.value = terms.map((termItem) => termItem.copyWith(isChecked: !allAgreed.value)).toList();
    allAgreed.value = !allAgreed.value;
  }
}
