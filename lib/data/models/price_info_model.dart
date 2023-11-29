import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/data/models/quote_info_model.dart';

part 'price_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PriceInfoModel {
  String? symbol;
  String? name;
  int? decimals;
  String? address;
  String? logoUrl;
  List<QuoteInfoModel>? quotes;

  PriceInfoModel({
    this.symbol,
    this.name,
    this.decimals,
    this.address,
    this.logoUrl,
    this.quotes,
  });

  factory PriceInfoModel.fromJson(Map<String, dynamic> json) => _$PriceInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$PriceInfoModelToJson(this);
}
