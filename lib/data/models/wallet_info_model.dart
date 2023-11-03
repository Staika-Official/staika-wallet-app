import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/data/models/quote_info_model.dart';

part 'wallet_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletInfoModel {
  int? amount;
  String? uiAmountString;
  String? symbol;
  String? name;
  int? decimals;
  String? tokenAddress;
  String? logoUrl;
  List<QuoteInfoModel>? quotes;

  WalletInfoModel({
    this.amount,
    this.uiAmountString,
    this.symbol,
    this.name,
    this.decimals,
    this.tokenAddress,
    this.logoUrl,
    this.quotes,
  });

  factory WalletInfoModel.fromJson(Map<String, dynamic> json) => _$WalletInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletInfoModelToJson(this);
}
