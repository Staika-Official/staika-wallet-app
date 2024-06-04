import 'package:json_annotation/json_annotation.dart';

part 'wallet_nft_transfer_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletNftTransferModel {
  String toPublicKey;
  String encodedTransaction;
  bool feePay;

  WalletNftTransferModel({
    required this.toPublicKey,
    required this.encodedTransaction,
    required this.feePay,
  });

  factory WalletNftTransferModel.fromJson(Map<String, dynamic> json) => _$WalletNftTransferModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletNftTransferModelToJson(this);
}
