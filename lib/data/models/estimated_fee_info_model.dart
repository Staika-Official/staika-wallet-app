import 'package:json_annotation/json_annotation.dart';

part 'estimated_fee_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class EstimatedFeeInfoModel {
  int amount;
  String uiAmountString;

  EstimatedFeeInfoModel({
    required this.amount,
    required this.uiAmountString,
  });

  factory EstimatedFeeInfoModel.fromJson(Map<String, dynamic> json) => _$EstimatedFeeInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$EstimatedFeeInfoModelToJson(this);
}
