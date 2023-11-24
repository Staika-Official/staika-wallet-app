import 'package:json_annotation/json_annotation.dart';

part 'terms_history_item_model.g.dart';

@JsonSerializable()
class TermsHistoryItemModel {
  bool activated;
  String boardType;

  TermsHistoryItemModel({
    required this.activated,
    required this.boardType,
  });

  factory TermsHistoryItemModel.fromJson(Map<String, dynamic> json) => _$TermsHistoryItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$TermsHistoryItemModelToJson(this);
}
