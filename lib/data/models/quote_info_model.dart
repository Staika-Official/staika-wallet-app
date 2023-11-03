import 'package:json_annotation/json_annotation.dart';

part 'quote_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class QuoteInfoModel {
  String? currency;
  double? price;
  String? lastUpdated;
  double? percentChange1h;

  QuoteInfoModel({
    this.currency,
    this.price,
    this.lastUpdated,
    this.percentChange1h,
  });

  factory QuoteInfoModel.fromJson(Map<String, dynamic> json) => _$QuoteInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuoteInfoModelToJson(this);
}
