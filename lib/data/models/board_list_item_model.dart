import 'package:freezed_annotation/freezed_annotation.dart';

part 'board_list_item_model.freezed.dart';
part 'board_list_item_model.g.dart';

@freezed
class BoardListItem with _$BoardListItem {
  const factory BoardListItem({
    required String title,
    required String date,
    required String content,
  }) = _BoardListItem;

  factory BoardListItem.fromJson(Map<String, Object?> json) => _$BoardListItemFromJson(json);
}
