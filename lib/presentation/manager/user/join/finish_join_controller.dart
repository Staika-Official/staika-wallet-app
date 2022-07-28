import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class FinishJoinController extends BaseGetXController {
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
  final RxBool hasIntegration = RxBool(false);

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list;
  }

  void next() {
    localSaveUseCase.saveSignInStep(step: SignInStep.complete);
    Get.offAndToNamed(Routes.coinList);
  }

  @override
  void onReady() {
    super.onReady();
    getProviders();
  }

  void getProviders() async {
    List<String>? providers = await localSaveUseCase.loadProviders();
    if (providers == null) {
      return;
    }
    hasIntegration.value = providers.length > 1;
  }
}
