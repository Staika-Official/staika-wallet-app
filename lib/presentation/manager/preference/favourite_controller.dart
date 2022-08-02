import 'package:get/get.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class FavouriteController extends BaseGetXController with KeyboardVisibilityMixin implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> favoriteList = RxList();
  final SendUseCase _sendUseCase = SendUseCase();
  final RxBool favourite = true.obs;
  final RxString nickname = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeyboardVisible = false.obs;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_sendUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    keyboardSubscription = initKeyboardVisibilityListener(isKeyboardVisible);
    _getFavoriteList();
  }

  @override
  selectMember(SendModel member) {
    return;
  }

  @override
  selectFavorite(SendModel item) {
    favoriteList.value = _sendUseCase.selectFavorite(favoriteList, item);
  }

  void toggleFavourite() {
    favourite.value = !favourite.value;
  }

  _getFavoriteList() async {
    favoriteList.value = await _sendUseCase.getFavoriteList();
  }
}
