import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/terms_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class JoinTermController extends BaseGetXController {
  final TermsUseCase _termsUseCase = TermsUseCase();
  final RxBool allAgreed = false.obs;
  final RxBool isRequiredAgreed = false.obs;
  final RxList<BoardPostsModel> terms = List<BoardPostsModel>.empty().obs;
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  @override
  void onReady() async {
    terms.value = await _termsUseCase.getTermsList(boardTypes: 'TERMS,PRIVACY,MARKETING');
  }

  void checkTerm(BoardPostsModel term) {
    terms.value = _termsUseCase.checkTerm(list: terms, selectTerm: term);
    allAgreed.value = terms.every((term) => term.isChecked);
    isRequiredAgreed.value = terms.every((element) => !element.isRequired || (element.isRequired && element.isChecked));
  }

  void checkAll() {
    terms.value = _termsUseCase.checkAll(list: terms, allAgreed: allAgreed.value);
    allAgreed.value = !allAgreed.value;
    isRequiredAgreed.value = allAgreed.value;
  }

  void agreeJoinTerms({Function(Map error)? error}) async {
    if (await _termsUseCase.agreeJoinTerms(terms.map((model) => TermsHistoryModel(terms: model.title, postId: model.id, activated: model.isChecked, boardType: model.boardType)).toList(),
        errorCallback: error)) {
      next();
    }
  }

  Future<bool> checkHasWallet() async {
    final String? userId = await _localSaveUseCase.loadUaaId();
    if (userId != null) {
      return await _termsUseCase.checkHasWallet(userId);
    } else {
      return Future(() => false);
    }
  }

  void next() async {
    SignInStep step = SignInStep.password;
    String routeName = Routes.joinVerificationEmail;
    bool hasWallet = await checkHasWallet();
    switch (AuthService.to.socialType.value) {
      case SocialType.test:
        routeName = Routes.joinVerificationEmail;
        break;
      case SocialType.apple:
        String? email = await _localSaveUseCase.loadEmail();
        if (email != null) {
          step = SignInStep.password;
          routeName = hasWallet ? Routes.coinList : Routes.joinCreationWalletPassword;
        } else {
          sendErrorMessage(
            'Email must be not null!',
            type: ErrorViewType.confirm,
          );
        }
        break;
      case SocialType.empty:
      case SocialType.google:
        step = SignInStep.password;
        routeName = hasWallet ? Routes.coinList : Routes.joinCreationWalletPassword;
        break;
    }
    await _localSaveUseCase.saveSignInStep(step: step);
    Get.toNamed(routeName);
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_termsUseCase];
  }
}
