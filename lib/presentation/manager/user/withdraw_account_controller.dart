import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/domain/use_cases/withdraw_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class WithdrawAccountController extends BaseGetXController {
  final WithdrawUseCase _withdrawUseCase = WithdrawUseCase();
  final RxList<TokenInfoModel> tokenList = RxList.empty();
  final Rx<List<BoardPostsModel>> withdrawInfoList = Rx([]);
  final RxBool isLoading = RxBool(true);
  final RxBool isWithdrawable = RxBool(true);

  // RxBool get isWithdrawable {
  //   return tokenList.every((token) => token.amount == 0).obs;
  // }

  RxBool get checkAll {
    return withdrawInfoList.value.every((term) => term.isChecked == true).obs;
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_withdrawUseCase];
  }

  @override
  void onInit() async {
    super.onInit();
    // tokenList.addAll(await _withdrawUseCase.getTokenList());
    withdrawInfoList.value = await _withdrawUseCase.getWithdrawInfo();
    isLoading.value = false;
  }

  void checkAllSteps() {
    withdrawInfoList.update((infoList) {
      bool initialCheckAll = !checkAll.value;
      for (var item in infoList!) {
        item.isChecked = initialCheckAll;
      }
    });
  }

  void checkStep(BoardPostsModel term) {
    int index = withdrawInfoList.value.indexOf(term);
    withdrawInfoList.update((infoList) {
      infoList![index].isChecked = !(infoList[index].isChecked);
    });
  }

  void withdrawAccount() async {
    _withdrawUseCase.withdrawAccount().then((value) async {
      Get.offAllNamed(Routes.withdrawComplete);
    }).onError((error, stackTrace) {
      final errorMap = error as Map;
      if (errorMap['status'] == 422) {
        Get.back();
        sendErrorMessage(errorMap['errorMessage']);
      }
    });
  }

  void logout() {
    final LoginAndOutUseCase useCase = LoginAndOutUseCase();
    useCase.logout().then((value) async {
      if (value) {
        if (await GoogleSignIn().isSignedIn()) {
          GoogleSignIn().signOut();
        }
        AuthService.to.signInStep.value = SignInStep.init;
        Get.offAllNamed(Routes.init);
      }
    });
  }
}
