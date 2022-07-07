import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_secretkey_moel.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/07
/// Time: 4:38 오후
@JsonSerializable()
class WalletSecretKeyModel {
  final String secretKey;

  WalletSecretKeyModel({required this.secretKey});

  factory WalletSecretKeyModel.fromJson(Map<String, dynamic> json) =>
      _$WalletSecretKeyModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletSecretKeyModelToJson(this);
}
