import 'package:json_annotation/json_annotation.dart';

part 'test_wallet_create_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TestWalletCreateModel {
  String email;
  String password;
  String address;
  String secretKey;

  TestWalletCreateModel({
    required this.email,
    required this.password,
    required this.address,
    required this.secretKey,
  });

  factory TestWalletCreateModel.fromJson(Map<String, dynamic> json) => _$TestWalletCreateModelFromJson(json);

  Map<String, dynamic> toJson() => _$TestWalletCreateModelToJson(this);
}
