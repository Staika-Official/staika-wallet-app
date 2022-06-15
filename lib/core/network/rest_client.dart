import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:staika_app/data/models/event_list_model.dart';
import 'package:staika_app/data/models/term_list_item_model.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: "https://picsum.photos/")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  @GET("/tasks")
  Future<String> getTasks();

  @GET("/v2/list")
  Future<List<EventListModel>> getEventList();

  @GET("/v2/list")
  Future<List<TermListItem>> getTermsList();
}
