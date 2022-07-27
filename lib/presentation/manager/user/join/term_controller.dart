import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/helpers.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/domain/entity/terms_history_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/terms_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class JoinTermController extends BaseGetXController {
  final TermsUseCase _joinTermsUseCase = TermsUseCase();
  final RxBool allAgreed = false.obs;
  final RxBool isRequiredAgreed = false.obs;
  final RxList<BoardPostsModel> terms = List<BoardPostsModel>.empty().obs;
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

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
    isRequiredAgreed.value = allAgreed.value;
  }

  void agreeJoinTerms({Function(String)? error}) async{
    if(await _joinTermsUseCase.agreeJoinTerms(terms.map((model) => TermsHistoryModel(terms: model.title, postId: model.id, activated: model.isChecked, boardType: model.boardType)).toList(), error: error)) {
      next();
    }
  }

  void next() async{
    SignInStep step = SignInStep.email;
    String routeName = Routes.joinVerificationEmail;
    switch (AuthService.to.socialType.value) {
      case SocialType.EMPTY:
      case SocialType.TEST:
        step = SignInStep.email;
        routeName = Routes.joinVerificationEmail;
        break;
      case SocialType.APPLE:
        String? email = await localSaveUseCase.loadEmail();
        if(email != null){
          if(isFakeEmail(email)){
            step = SignInStep.email;
            routeName = Routes.joinVerificationEmail;
          }else {
            step = SignInStep.password;
            routeName = Routes.joinCreationWalletPassword;
          }
        }else{
          sendErrorMessage('Email must be not null!', type: ErrorViewType.confirm);
        }
        break;
      case SocialType.KAKAO:
      case SocialType.GOOGLE:
        step = SignInStep.password;
        routeName = Routes.joinCreationWalletPassword;
        break;
    }
    localSaveUseCase.saveSignInStep(step: step);
    Get.toNamed(routeName);
  }

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_joinTermsUseCase);
  }
}
