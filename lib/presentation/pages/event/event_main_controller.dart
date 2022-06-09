import 'package:get/get.dart';
import 'package:staika_app/data/models/event_list_model.dart';
import 'package:staika_app/data/repositories/get_event_list_repo_impl.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 10:45 오전
class EventMainController extends GetxController {
  final GetEventListRepositoryImpl _im = GetEventListRepositoryImpl();
  final RxList<EventListModel> rxItems = List<EventListModel>.empty().obs;


    getImages() async {
    final List<EventListModel> items = await _im.getEventList();
    rxItems.value = items;
  }


}