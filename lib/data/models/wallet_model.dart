import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entities/wallet_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wallet_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:23 오전
///
@JsonSerializable()
class WalletModel extends WalletEntity {
  WalletModel(
      {required super.name,
      required super.nameIcon,
      required super.price,
      required super.exchange,
      required super.unit,
      required super.isNew,
      required super.currentExchange,
      required super.stateRate,
      required super.isUp});

  factory WalletModel.fromJson(Map<String, Object?> json) =>
      _$WalletModelFromJson(json);
}
