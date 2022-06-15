import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:staika_app/data/models/term_list_item_model.dart';

part 'verification_apis.g.dart';

@RestApi(baseUrl: "https://picsum.photos/")
abstract class VerificationApis {
  factory VerificationApis(Dio dio, {String baseUrl}) = _VerificationApis;

  @GET("/v2/list")
  Future<List<TermListItem>> getTermsList();
}
