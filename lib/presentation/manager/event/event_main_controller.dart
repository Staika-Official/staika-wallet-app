import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 10:45 오전
class EventMainController extends GetxController with NetworkState {


  @override
  void onReady() {

    // getNetworkDataHelper().execute<List<EventListModel>>(
    //     (cancelToken) {
    //       return _im.getEventList(cancelToken);
    //     }, (items) => rxItems.value = items,
    //     error: (error) => print(error));
  }

  @override
  void onClose() {
    print('onClose');
  }


}
