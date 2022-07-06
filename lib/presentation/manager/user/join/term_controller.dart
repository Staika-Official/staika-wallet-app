import 'package:get/get.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/domain/use_cases/join_terms_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class JoinTermController extends GetxController with NetworkState {
  final JoinTermsUseCase _joinTermsUseCase = JoinTermsUseCase();
  final RxBool allAgreed = false.obs;
  final RxList<BoardPostsModel> terms = List<BoardPostsModel>.empty().obs;

  @override
  void onInit() {
    super.onInit();
    _joinTermsUseCase.setNetworkDataHelper(getNetworkDataHelper());
  }

  @override
  void onReady() async {
    terms.value = await _joinTermsUseCase.getTermsList();
  }

  void checkTerm(BoardPostsModel term) {
    terms.value = _joinTermsUseCase.checkTerm(list: terms, selectTerm: term);
    allAgreed.value = terms.every((term) => term.isChecked);
  }

  void checkAll() {
    terms.value = _joinTermsUseCase.checkAll(list: terms, allAgreed: allAgreed.value);
    allAgreed.value = !allAgreed.value;
  }
  void next(){
    //fixme : 약관 체크 완료  RxEvent 소셜 타입 파싱후 이동 처리
    // final LoginController loginController = Get.find<LoginController>();
    // switch (loginController.socialType) {
    //   case SocialType.TEST:
    //   case SocialType.KAKAO:
    //   case SocialType.GOOGLE:
    //   // 지갑생성 비밀번호 UI
    //     Get.toNamed(Routes.joinVerificationEmail);
    //     break;
    //   case SocialType.APPLE:
    //     Get.toNamed(Routes.joinVerificationEmail);
    //     break;
    // }
  }
}
