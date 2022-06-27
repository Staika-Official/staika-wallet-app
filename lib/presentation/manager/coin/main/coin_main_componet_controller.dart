import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/coin_main_profile_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/profile_repo_impl.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/get_service.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends GetxController {
  final ProfileRepositoryImpl _profileRepositoryImpl = ProfileRepositoryImpl();

  final WalletsUseCase _walletsUseCase = WalletsUseCase();


  List<WalletModel> getWallets() {
    return _walletsUseCase.getWalletModels();
  }

  CoinMainProfileModel getProfile() {
    return _profileRepositoryImpl.getProfile();
  }

  void selectModelItem(WalletModel item) {
    Get.find<EventService>().eventModel.eventPost(item);
  }
}
