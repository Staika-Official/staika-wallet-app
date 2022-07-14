import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class FavouriteController extends BaseGetXController with KeyboardVisibilityMixin {
  final RxBool favourite = true.obs;
  final RxString nickname = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeyboardVisible = false.obs;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list;
  }

  @override
  void onInit() {
    keyboardSubscription = initKeyboardVisibilityListener(isKeyboardVisible);
    super.onInit();
  }

  void toggleFavourite() {
    favourite.value = !favourite.value;
  }
}
