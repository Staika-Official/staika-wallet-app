import 'package:staika_app/data/models/event_list_model.dart';
import 'package:staika_app/data/repositories/base_repository_jmpl.dart';
import 'package:staika_app/domain/repositories/event_list_repo.dart';
import 'package:dio/dio.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 11:25 오전
class EventListRepositoryImpl extends BaseRepository implements GetEventListRepository {
  @override
  BaseUrl baseUrl = BaseUrl.photos;

  @override
  Future<List<EventListModel>> getEventList(CancelToken cancelToken) async {
    return getAPIClient().getEventList(cancelToken);
  }

}
