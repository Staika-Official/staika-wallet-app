import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class FinishJoinController extends GetxController {
  final LocalSaveUseCase  localSaveUseCase = LocalSaveUseCase();

  void next(){
    localSaveUseCase.saveSignInStep(step: SignInStep.complete);
    Get.offAndToNamed(Routes.coinList);
  }
}