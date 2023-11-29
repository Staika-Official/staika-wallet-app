import 'package:json_annotation/json_annotation.dart';

part 'wallet_solana_transfer_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletSolanaTransferResponseModel {
  String onChainTransferId;
  String explorerUrl;

  WalletSolanaTransferResponseModel({
    required this.onChainTransferId,
    required this.explorerUrl,
  });

  factory WalletSolanaTransferResponseModel.fromJson(Map<String, dynamic> json) => _$WalletSolanaTransferResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletSolanaTransferResponseModelToJson(this);
}
