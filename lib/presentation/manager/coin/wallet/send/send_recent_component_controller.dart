import 'package:get/get.dart';
import 'package:staika_app/data/models/send_recent_model.dart';

import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:33 오전
class SendRecentComponentController extends GetxController implements SelectFavoriteImp<SendRecentModel> {
  final RxList<SendRecentModel> recentList = List<SendRecentModel>.empty().obs;
  final SendUseCase _sendUseCase = SendUseCase();

  @override
  void onInit() {
    getRecentList();
  }

  getRecentList() {
    recentList.value = _sendUseCase.getRecentList();
  }

  @override
  selectFavorite(SendRecentModel item) {
    recentList.value =_sendUseCase.selectFavorite(recentList, item);

  }
}
