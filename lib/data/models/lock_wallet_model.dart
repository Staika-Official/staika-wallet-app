import 'package:json_annotation/json_annotation.dart';

part 'lock_wallet_model.g.dart';

/// app-flutter
/// Created by Kang jihwan
/// Date: 2023/03/23
/// Time: 14:43 오후
///
@JsonSerializable()
class LockWalletModel {
  List<LockWalletItemModel> itemList;

  LockWalletModel({required this.itemList});

  factory LockWalletModel.fromJson(Map<String, dynamic> json) => _$LockWalletModelFromJson(json);

  Map<String, dynamic> toJson() => _$LockWalletModelToJson(this);
}

@JsonSerializable()
class LockWalletItemModel {
  String address;
  String transaction;
  int amount;
  String createdDate;
  String tokenAddress;

  LockWalletItemModel({
    this.address = '',
    this.transaction = '',
    this.amount = 0,
    this.createdDate = '',
    this.tokenAddress = '',
  });

  factory LockWalletItemModel.fromJson(Map<String, dynamic> json) => _$LockWalletItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$LockWalletItemModelToJson(this);
}
