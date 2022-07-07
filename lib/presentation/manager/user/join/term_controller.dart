import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/domain/use_cases/join_terms_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class JoinTermController extends GetxController with NetworkState {
  final JoinTermsUseCase _joinTermsUseCase = JoinTermsUseCase();
  final RxBool allAgreed = false.obs;
  final RxBool isRequiredAgreed = false.obs;
  final RxList<BoardPostsModel> terms = List<BoardPostsModel>.empty().obs;
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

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
    isRequiredAgreed.value = terms.every((element) => !element.isRequired || (element.isRequired && element.isChecked));
  }

  void checkAll() {
    terms.value = _joinTermsUseCase.checkAll(list: terms, allAgreed: allAgreed.value);
    allAgreed.value = !allAgreed.value;
    isRequiredAgreed.value = !allAgreed.value;
  }

  void next() {
    switch (AuthService.to.socialType.value) {
      case SocialType.APPLE:
      case SocialType.EMPTY:
      case SocialType.TEST:
        localSaveUseCase.saveSignInStep(step: SignInStep.email);
        Get.toNamed(Routes.joinVerificationEmail);
        break;
      case SocialType.KAKAO:
      case SocialType.GOOGLE:
        localSaveUseCase.saveSignInStep(step: SignInStep.password);
        Get.toNamed(Routes.joinCreationWalletPassword);
        break;
    }
  }
}
