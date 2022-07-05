import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/event_list_model.dart';
import 'package:staika_app/data/repositories/event_list_repo_impl.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 10:45 오전
class EventMainController extends GetxController with NetworkState {
  final EventListRepositoryImpl _im = EventListRepositoryImpl();
  final RxList<EventListModel> rxItems = List<EventListModel>.empty().obs;

  @override
  void onReady() {

    getNetworkDataHelper().execute<List<EventListModel>>(
        (cancelToken) {
          return _im.getEventList(cancelToken);
        }, (items) => rxItems.value = items,
        error: (error) => print(error));


    getNetworkDataHelper().cancelAll();

  }

  @override
  void onClose() {
    print('onClose');
  }

// getImages() async {
//   final List<EventListModel> items = await _im.getEventList();
//   rxItems.value = items;
// }
}
