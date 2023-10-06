import 'package:freezed_annotation/freezed_annotation.dart';

part 'amount_entity.freezed.dart';
part 'amount_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/17
/// Time: 5:49 오후

@freezed
class AmountEntity with _$AmountEntity {
  const factory AmountEntity({
    @Default(0) int amount,
    @Default('0') String uiAmountString,
  }) = _AmountEntity;

  factory AmountEntity.fromJson(Map<String, Object?> json) => _$AmountEntityFromJson(json);
}
