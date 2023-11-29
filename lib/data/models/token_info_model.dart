import 'package:json_annotation/json_annotation.dart';

part 'token_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TokenInfoModel {
  int? amount;
  String? uiAmountString;
  String? symbol;
  String? name;
  int? decimals;
  String? tokenAddress;
  String? logoUrl;

  TokenInfoModel({
    this.amount,
    this.uiAmountString,
    this.symbol,
    this.name,
    this.decimals,
    this.tokenAddress,
    this.logoUrl,
  });

  factory TokenInfoModel.fromJson(Map<String, dynamic> json) => _$TokenInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$TokenInfoModelToJson(this);
}
