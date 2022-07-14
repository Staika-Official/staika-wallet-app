import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';

part 'feeInfo_entity.freezed.dart';
part 'feeInfo_entity.g.dart';


/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/17
/// Time: 5:52 오후
@freezed
class FeeInfoEntity with _$FeeInfoEntity {
  const factory FeeInfoEntity({
    @Default(0) int amount,
    @Default('') String uiAmountString,
  }) = _FeeInfoEntity;

  factory FeeInfoEntity.fromJson(Map<String, Object?> json) =>
      _$FeeInfoEntityFromJson(json);
}