import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

class GlobalController extends SuperController {
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  @override
  void onDetached() {
    _localSaveUseCase.saveRPCRequestTime(dateTime: null);
    // TODO: implement onDetached
  }

  @override
  void onHidden() {
    // TODO: implement onHidden
  }

  @override
  void onInactive() {
    // TODO: implement onInactive
  }

  @override
  void onPaused() {
    // TODO: implement onPaused
  }

  @override
  void onResumed() {
    // TODO: implement onResumed
  }
}
