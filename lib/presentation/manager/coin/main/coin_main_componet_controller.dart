import 'package:get/get.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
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
  final MemberUseCase  _memberUseCase = MemberUseCase();
  final Rx<MemberUserEntity> memberInfo = Rx(const MemberUserEntity(id: 0));

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase)..add(_memberUseCase);
  }

  List<WalletModel> getWallets() {
    return _walletsUseCase.getWalletModels();
  }

  @override
  void onReady() {
    super.onReady();
    getMemberUser();
    _walletsUseCase.getInfo();

  }
  void getMemberUser() async{
    final MemberUserEntity entity = await _memberUseCase.getMemberUserInfo();
    memberInfo.value = entity;

  }

  void selectModelItem(WalletModel item) {
    Get.find<EventService>().eventModel.eventPost(item);
  }


}
