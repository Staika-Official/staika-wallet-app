
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/evnet_model.dart';
import 'package:staika_app/data/models/coin_main_profile_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/profile_repo_impl.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends GetxController {

  final ProfileRepositoryImpl _profileRepositoryImpl = ProfileRepositoryImpl();

  final BehaviorSubject<WalletModel> _selectSubject = BehaviorSubject<WalletModel>();
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final T a = T();

  @override
  void onInit() {
    // RxEventBus.getInstance().oneEventRegisterListener(a);
  }

  List<WalletModel> getWallets() {
    return _walletsUseCase.getWalletModels();
  }

  CoinMainProfileModel getProfile() {
    return _profileRepositoryImpl.getProfile();
  }

  WalletModel getSelectModel() {

    return _walletsUseCase.getWalletModels().first;
  }

  void selectModelItem(WalletModel item) {
  a.eventPost(item);
    // _selectSubject.add(item);
  }
}

class T implements OnEventListener<A> {

  @override
  void onEvent(A e) {
    print(e.model.toJson());
  }

  void eventPost(WalletModel model) async{
    final A f = A();
    f..model= model..key = T;

    RxEventBus.getInstance().postOneEvent(f);
  }

  T() {
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  Type get key => T;


}

