import 'package:get/get.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/data/repositories/send_recent_repo_impl.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:33 오전
class SendRecentComponentController extends GetxController {
  final SendRecentRepositoryImpl _impl = SendRecentRepositoryImpl();
  final RxList<SendRecentModel> recentList = List<SendRecentModel>.empty().obs;

  getRecentList() {
    recentList.value = _impl.getRecentList();
  }
}
