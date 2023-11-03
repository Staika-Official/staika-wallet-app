import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/domain/entity/account_entity.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/feeInfo_entity.dart';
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
  List<WalletItemModel> itemList;

  WalletModel({required this.itemList});

  factory WalletModel.fromJson(Map<String, dynamic> json) => _$WalletModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletModelToJson(this);
}

@JsonSerializable()
class WalletItemModel {
  String publicKey;
  WalletInfoEntity owner;
  TokenInfoEntity tokenInfo;
  AmountEntity balance;
  List<WalletPriceInfoModel> priceInfo;
  AmountEntity solBalance;
  List<WalletPriceInfoModel> solPriceInfo;
  bool isNew;
  Currency currency = Currency.krw;

  WalletItemModel({
    this.publicKey = '',
    this.isNew = false,
    this.owner = const WalletInfoEntity(),
    this.tokenInfo = const TokenInfoEntity(),
    this.balance = const AmountEntity(),
    this.solBalance = const AmountEntity(),
    required this.priceInfo,
    required this.solPriceInfo,
  });

  factory WalletItemModel.fromJson(Map<String, dynamic> json) => _$WalletItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletItemModelToJson(this);
}

@JsonSerializable()
class WalletPriceInfoModel {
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
  final bool isUp;

  WalletPriceInfoModel(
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
      this.marketCapDateTimeUI = '',
      this.isUp = false});

  factory WalletPriceInfoModel.fromJson(Map<String, Object?> json) => _$WalletPriceInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletPriceInfoModelToJson(this);
}

@JsonSerializable()
class TransactionModel {
  String signature;
  String timestamp;
  String confirmationStatus;
  dynamic err;
  String solScanUrl;
  String transactionMonitorUrl;
  AccountEntity source;
  AccountEntity destination;
  List<String> type;
  AmountEntity amount;
  AmountEntity postBalance;
  FeeInfoEntity fee;
  TransactionType transactionType;
  String transactionAmountUI;
  String transactionTypeUI;
  String nickNameUI;
  String publicKeyUI;

  TransactionModel(
      {this.signature = '',
      this.timestamp = '',
      this.confirmationStatus = '',
      this.err = '',
      this.nickNameUI = '',
      this.publicKeyUI = '',
      this.solScanUrl = '',
      this.transactionMonitorUrl = '',
      this.transactionAmountUI = '',
      this.transactionTypeUI = '',
      this.source = const AccountEntity(),
      this.destination = const AccountEntity(),
      this.type = const [],
      this.amount = const AmountEntity(),
      this.postBalance = const AmountEntity(),
      this.fee = const FeeInfoEntity(),
      this.transactionType = TransactionType.inbound});

  factory TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);
}
