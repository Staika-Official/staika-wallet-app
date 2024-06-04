import 'package:json_annotation/json_annotation.dart';

part 'transaction_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TransactionInfoModel {
  String? signature;
  String? fromPublicKey;
  String? fromOwnerPublicKey;
  int? fee;
  String? feeSymbol;
  String? toPublicKey;
  String? toOwnerPublicKey;
  String? type;
  String? symbol;
  int? amount;
  String? uiAmountString;
  String? uiFeeString;
  String? error;
  String? explorerUrl;
  String? createdDate;

  TransactionInfoModel({
    this.signature,
    this.fromPublicKey,
    this.fromOwnerPublicKey,
    this.fee,
    this.feeSymbol,
    this.toPublicKey,
    this.toOwnerPublicKey,
    this.type,
    this.symbol,
    this.amount,
    this.uiAmountString,
    this.uiFeeString,
    this.error,
    this.explorerUrl,
    this.createdDate,
  });

  factory TransactionInfoModel.fromJson(Map<String, dynamic> json) => _$TransactionInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionInfoModelToJson(this);
}
