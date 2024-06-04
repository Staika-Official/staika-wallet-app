import 'package:json_annotation/json_annotation.dart';

part 'wallet_nft_transactions_list_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletNftTransactionsListModel {
  bool hasNext;
  String? cursor;
  List<NftTransaction> transactions;

  WalletNftTransactionsListModel({required this.hasNext, this.cursor, required this.transactions});

  factory WalletNftTransactionsListModel.fromJson(Map<String, dynamic> json) => _$WalletNftTransactionsListModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletNftTransactionsListModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class NftTransaction {
  String? signature;
  String? type;
  String? createdDate;
  String? explorerUrl;
  String? error;

  NftTransaction({this.signature, this.type, this.createdDate, this.explorerUrl, this.error});

  factory NftTransaction.fromJson(Map<String, dynamic> json) => _$NftTransactionFromJson(json);

  Map<String, dynamic> toJson() => _$NftTransactionToJson(this);
}
