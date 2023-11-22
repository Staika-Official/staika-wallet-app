import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/models/terms_history_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/terms_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationTermsController extends BaseGetXController implements OnEventListener<SelfAuthenticationEvent> {
  final TermsUseCase _termsUseCase = TermsUseCase();
  final RxBool allAgreed = false.obs;
  final RxBool isRequiredAgreed = false.obs;
  final RxList<BoardPostsModel> terms = List<BoardPostsModel>.empty().obs;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_termsUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    RxEventBus.getInstance().registerListener(this);
  }

  @override
  void onReady() {
    getTermsList();
    super.onReady();
  }

  @override
  void onClose() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
    super.onClose();
  }

  void getTermsList() async {
    terms.value = await _termsUseCase.getTermsList(boardTypes: 'IDENTITY_A,IDENTITY_B,IDENTITY_C,IDENTITY_D,IDENTITY_E');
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

  void next({Function(Map error)? errorCallback}) async {
    await _termsUseCase.agreeJoinTerms(terms.map((term) => TermsHistoryModel(terms: term.title, postId: term.id, activated: term.isChecked, boardType: term.boardType)).toList(),
        errorCallback: errorCallback);
    Get.toNamed(Routes.verificationName);
  }

  @override
  void onEvent(SelfAuthenticationEvent e) {
    Get.back();
  }
}
