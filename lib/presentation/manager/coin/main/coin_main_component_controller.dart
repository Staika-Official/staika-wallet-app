import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends BaseGetXController {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final MemberUseCase _memberUseCase = MemberUseCase();
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: 0));
  final Rx<WalletModel> walletModelItems = Rx(WalletModel(itemList: []));

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list
      ..add(_walletsUseCase)
      ..add(_memberUseCase);
  }

  void getWallets() async {
    _walletsUseCase.getWalletModels().then((value) => walletModelItems.value = value);
  }

  @override
  void onInit() {
    super.onInit();
    getWallets();
    OnEventMemberUserModel(user);
  }

  @override
  void onReady() async {
    super.onReady();
    user.value = await initMemberInfo();
  }

  void next(WalletItemModel item) {
    RxEventBus.getInstance().postOneEvent(item);
    Get.toNamed(Routes.coinDetail);
  }

  Future<MemberUserModel> initMemberInfo() async {
    MemberUserModel user = await _memberUseCase.getMemberUserInfo();
    return user;
  }
}
