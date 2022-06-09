import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/data/models/event_list_model.dart';
import 'package:staika_app/domain/repositories/get_event_list_repo.dart';
import 'package:dio/dio.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/09
/// Time: 11:25 오전
class GetEventListRepositoryImpl implements GetEventListRepository {

  @override
  Future<List<EventListModel>> getEventList() async{
    final Dio dio = Dio();
    final RestClient client = RestClient(dio);
    return client.getEventList();
  }

}