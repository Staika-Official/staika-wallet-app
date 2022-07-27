import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 11:33 오전
///
class CreationWalletController extends BaseGetXController {
  final CreationWalletUseCase _useCase = CreationWalletUseCase();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_useCase);
  }

  createWallet() {
    _useCase.createWallet().then((value) {
      if (value) {
        LocalSaveUseCase().saveSignInStep(step: SignInStep.finish);
        Get.offAllNamed(Routes.joinFinish);
      } else {
        getNetWorkState().value = NetWorkState.Error;
      }
    });
  }

  void laterReTry() {
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    localSaveUseCase.removeAllData();
    AuthService.to.signInStep.value = SignInStep.init;
    Get.offAllNamed(Routes.init);
  }

  @override
  void onReady() {
    super.onReady();
    createWallet();
  }
}
