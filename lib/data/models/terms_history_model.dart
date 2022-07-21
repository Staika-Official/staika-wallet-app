import 'package:json_annotation/json_annotation.dart';

part 'terms_history_model.g.dart';

@JsonSerializable()
class TermsHistoryModel {
  String terms;
  int postId;
  bool activated;

  TermsHistoryModel({
    required this.terms,
    required this.postId,
    required this.activated
  });

  Map<String, dynamic> toJson() => _$TermsHistoryModelToJson(this);
}