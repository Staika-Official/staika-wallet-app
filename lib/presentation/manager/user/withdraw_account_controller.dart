import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/social_login.dart';
import 'package:staika_app/domain/use_cases/withdraw_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class WithdrawAccountController extends BaseGetXController {
  final WithdrawUseCase _withdrawUseCase = WithdrawUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final Rx<List<AccountInfoEntity>> accounts = Rx([]);
  final Rx<List<BoardPostsModel>> withdrawInfoList = Rx([]);
  final RxBool isLoading = RxBool(true);

  RxBool get isWithdrawable {
    return accounts.value.every((account) => account.balance.amount == 0).obs;
  }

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
    accounts.value = await _withdrawUseCase.getAccountInfo();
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
    _withdrawUseCase.withdrawAccount().then((value) async{
      _localSaveUseCase.removeData();

      String? socialTypeStr = await _localSaveUseCase.loadSocialType();
      if(socialTypeStr != null && socialTypeStr.isNotEmpty){
        SocialType socialType = SocialType.values.where((element) => element.name == socialTypeStr).first;
        await SocialLoginAndOutFactory().getSocialObject(socialType).logout();
      }

      AuthService.to.signInStep.value = SignInStep.init;
      _localSaveUseCase.saveSignInStep(step: SignInStep.init);

      Get.offAllNamed(Routes.withdrawComplete);
    });
  }
}
