import 'package:freezed_annotation/freezed_annotation.dart';

part 'term_list_item_model.freezed.dart';
part 'term_list_item_model.g.dart';

@freezed
class TermListItem with _$TermListItem {
  const factory TermListItem({
    required String title,
    required String termCode,
    @Default(false) bool isRequired,
    @Default(false) bool isChecked,
  }) = _TermListItem;

  factory TermListItem.fromJson(Map<String, Object?> json) => _$TermListItemFromJson(json);
}
