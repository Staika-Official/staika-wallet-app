import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entity/token_info_entity.dart';

part 'price_Info_entity.freezed.dart';
part 'price_Info_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/16
/// Time: 7:05 오후
@freezed
class PriceInfoEntity with _$PriceInfoEntity {
  const factory PriceInfoEntity({
    @Default(<PriceInfo>[]) List<PriceInfo> priceInfo,
    @Default(TokenInfoEntity()) TokenInfoEntity tokenInfo,

}) = _PriceInfoEntity;
  factory PriceInfoEntity.fromJson(Map<String, Object?> json) =>
      _$PriceInfoEntityFromJson(json);
}

@freezed
class PriceInfo with _$PriceInfo {
  const factory PriceInfo({
    @Default('') String currency,
    @Default(0) double price,
    @Default(0) double volume24h,
    @Default(0) double volumeChange24h,
    @Default(0) double percentChange1h,
    @Default(0) double percentChange24h,
    @Default(0) double percentChange7d,
    @Default(0) double marketCap,
    @Default(0) double marketCapDominance,
    @Default(0) double fullyDilutedMarketCap,
    @Default('') String lastUpdated,
}) = _PriceInfo;

  factory PriceInfo.fromJson(Map<String, Object?> json) =>
      _$PriceInfoFromJson(json);
}