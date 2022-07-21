import 'package:freezed_annotation/freezed_annotation.dart';

part 'terms_history_entity.g.dart';
part 'terms_history_entity.freezed.dart';

@freezed
class TermsHistoryEntity with _$TermsHistoryEntity {
  const factory TermsHistoryEntity({
    @Default(0) int statusCode,
    required int effectedCount
  }) = _TermsHistoryEntity;

  factory TermsHistoryEntity.fromJson(Map<String, dynamic> json) => _$TermsHistoryEntityFromJson(json);
}