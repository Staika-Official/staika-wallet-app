import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';

part 'price_model.g.dart';


@JsonSerializable()
class PriceModel{
  SendModel sendModel;
  WalletItemModel itemModel;
  double amount;
  String secretKey;

  PriceModel({
    required this.sendModel,
    required this.itemModel,
    this.amount = 0.0,
    this.secretKey = ''
  });

  factory PriceModel.fromJson(Map<String, dynamic> json) => _$PriceModelFromJson(json);

  Map<String, dynamic> toJson() => _$PriceModelToJson(this);
}