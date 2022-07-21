import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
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
  double currentSumPrice;
  String currentSumPriceUI;
  List<WalletItemModel> itemList;

  WalletModel({this.currentSumPrice = 0, this.currentSumPriceUI ='', required this.itemList });

  factory WalletModel.fromJson(Map<String, dynamic> json) => _$WalletModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletModelToJson(this);
}
@JsonSerializable()
class WalletItemModel{
  String publicKey;
  WalletInfoEntity owner;
  TokenInfoEntity tokenInfo;
  AmountEntity balance;
  PriceInfoModel priceInfo;
  AmountEntity solBalance;
  bool isUp;
  bool isNew;
  String priceUI;

  WalletItemModel({
    this.publicKey = '',
    this.priceUI = '',
    this.isUp = false,
    this.isNew = false,
    this.owner = const WalletInfoEntity(),
    this.tokenInfo = const TokenInfoEntity(),
    this.balance = const AmountEntity(),
    this.solBalance = const AmountEntity(),
    required this.priceInfo,
  }) ;

  factory WalletItemModel.fromJson(Map<String, dynamic> json) => _$WalletItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletItemModelToJson(this);
}
@JsonSerializable()
class PriceInfoModel {
  final String currency;
  final double price;
  final double volume24h;
  final double volumeChange24h;
  final double percentChange1h;
  final double percentChange24h;
  final double percentChange7d;
  final double marketCap;
  final double marketCapDominance;
  final double fullyDilutedMarketCap;
  final String lastUpdated;
  final String priceUI;
  final String percentChange1hUI;
  final String marketCapDateTimeUI;

  PriceInfoModel(
      {this.currency = '',
      this.price = 0,
      this.volume24h = 0,
      this.volumeChange24h = 0,
      this.percentChange1h = 0,
      this.percentChange24h = 0,
      this.percentChange7d = 0,
      this.marketCap = 0,
      this.marketCapDominance = 0,
      this.fullyDilutedMarketCap = 0,
      this.lastUpdated = '',
      this.priceUI = '',
      this.percentChange1hUI = '',
      this.marketCapDateTimeUI = '',});


  factory PriceInfoModel.fromJson(Map<String, Object?> json) => _$PriceInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$PriceInfoModelToJson(this);
}
