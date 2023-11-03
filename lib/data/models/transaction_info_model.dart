import 'package:json_annotation/json_annotation.dart';

part 'transaction_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TransactionInfoModel {
  String? signature;
  String? explorerUrl;
  String? createdDate;
  String? fromPublicKey;
  String? toPublicKey;
  String? type;
  String? symbol;
  int? amount;
  String? feeSymbol;
  int? fee;
  String? uiFeeString;
  String? uiAmountString;

  TransactionInfoModel({
    this.signature,
    this.explorerUrl,
    this.createdDate,
    this.fromPublicKey,
    this.toPublicKey,
    this.type,
    this.symbol,
    this.amount,
    this.feeSymbol,
    this.fee,
    this.uiFeeString,
    this.uiAmountString,
  });

  factory TransactionInfoModel.fromJson(Map<String, dynamic> json) => _$TransactionInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionInfoModelToJson(this);
}
