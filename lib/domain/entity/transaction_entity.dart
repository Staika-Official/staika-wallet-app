import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entity/account_entity.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/feeInfo_entity.dart';

part 'transaction_entity.freezed.dart';

part 'transaction_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/17
/// Time: 10:11 오전
@freezed
class TransactionEntity with _$TransactionEntity {
  const factory TransactionEntity({
    @Default('') String signature,
    @Default('2022-05-25T08:31:44+09:00') String timestamp,
    required AccountEntity source,
    required AccountEntity destination,
    @Default('') String type,
    required AmountEntity amount,
    required AmountEntity postBalance,
    required FeeInfoEntity fee,
  }) = _TransactionEntity;

  factory TransactionEntity.fromJson(Map<String, Object?> json) =>
      _$TransactionEntityFromJson(json);
}





