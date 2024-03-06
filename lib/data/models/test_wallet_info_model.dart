import 'package:json_annotation/json_annotation.dart';

part 'test_wallet_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TestWalletInfoModel {
  int id;
  String email;
  String password;
  String address;
  String secretKey;

  TestWalletInfoModel({
    required this.id,
    required this.email,
    required this.password,
    required this.address,
    required this.secretKey,
  });

  factory TestWalletInfoModel.fromJson(Map<String, dynamic> json) => _$TestWalletInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$TestWalletInfoModelToJson(this);
}
