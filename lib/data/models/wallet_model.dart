
import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/token_info_entity.dart';
import 'package:staika_app/domain/entity/wallet_info_entity.dart';

part 'wallet_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:23 오전
///
@JsonSerializable()
class WalletModel {
   String publicKey;
   WalletInfoEntity owner;
   TokenInfoEntity tokenInfo;
   AmountEntity balance;
   PriceInfo priceInfo;
   bool isUp ;
   bool isNew;

  WalletModel({
    this.publicKey = '',
    this.isUp = false,
    this.isNew = false,
    required this.owner,
    required this.tokenInfo,
    required this.balance,
    required this.priceInfo,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) =>
      _$WalletModelFromJson(json);
  Map<String, dynamic> toJson() => _$WalletModelToJson(this);
}
