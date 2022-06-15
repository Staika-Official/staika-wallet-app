import 'package:staika_app/core/network/api_client.dart';
import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/data/models/event_list_model.dart';
import 'package:staika_app/domain/repositories/event_list_repo.dart';


/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/09
/// Time: 11:25 오전
class EventListRepositoryImpl implements GetEventListRepository {

  @override
  Future<List<EventListModel>> getEventList() async{

    APIClient apiClient = APIClient(isLogin: false ,baseUrl: 'https://picsum.photos/');

    return apiClient.getApiClient().getEventList();
  }

}