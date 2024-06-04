import 'package:json_annotation/json_annotation.dart';

part 'wallet_nft_transfer_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletNftTransferResponseModel {
  String signature;

  WalletNftTransferResponseModel({
    required this.signature,
  });

  factory WalletNftTransferResponseModel.fromJson(Map<String, dynamic> json) => _$WalletNftTransferResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletNftTransferResponseModelToJson(this);
}
