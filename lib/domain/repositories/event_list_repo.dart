import 'package:staika_app/data/models/event_list_model.dart';
import 'package:dio/dio.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/09
/// Time: 11:24 오전
abstract class GetEventListRepository{
  Future<List<EventListModel>> getEventList(CancelToken cancelToken);
}