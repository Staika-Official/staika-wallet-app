import 'package:json_annotation/json_annotation.dart';

part 'terms_history_model.g.dart';

@JsonSerializable()
class TermsHistoryModel {
  String terms;
  int postId;
  bool activated;
  String boardType;
  String clientId = 'WALLET';

  TermsHistoryModel({
    required this.terms,
    required this.postId,
    required this.activated,
    required this.boardType
  });

  Map<String, dynamic> toJson() => _$TermsHistoryModelToJson(this);
}