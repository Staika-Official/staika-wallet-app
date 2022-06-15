import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_recent_model.g.dart';
part 'send_recent_model.freezed.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:45 오전
///
///

@freezed
class SendRecentModel with _$SendRecentModel {
  const factory SendRecentModel({
    required int viewType,
    @Default('') String address ,
    @Default('') String profile ,
    @Default('') String name ,
    @Default('') String email ,
  }) = _SendRecentModel;

  factory SendRecentModel.fromJson(Map<String, Object?> json) =>
      _$SendRecentModelFromJson(json);
}

