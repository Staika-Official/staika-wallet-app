import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_list_model.freezed.dart';

part 'event_list_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/09
/// Time: 11:22 오전
///

@freezed
class EventListModel with _$EventListModel {
  const factory EventListModel(
      {required String id,
      required String author,
      required int width,
      required int height,
      required String url,
      required String download_url}) = _EventListModel;

  factory EventListModel.fromJson(Map<String, Object?> json) =>
      _$EventListModelFromJson(json);
}
