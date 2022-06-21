/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 10:17 오전
import 'package:get/get.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';

class SendFavoriteComponentController extends GetxController
    implements SelectFavoriteImp<SendRecentModel> {
  final RxList<SendRecentModel> favoriteList = List<SendRecentModel>.empty().obs;
  final SendUseCase _sendUseCase = SendUseCase();

  @override
  void onInit() {
    getFavoriteList();
  }

  getFavoriteList() {
    favoriteList.value = _sendUseCase.getFavoriteList();
  }

  @override
  selectFavorite(SendRecentModel item) {
    favoriteList.value = _sendUseCase.selectFavorite(favoriteList, item);
  }
}
