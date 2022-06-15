import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_friend_search_model.g.dart';
part 'send_friend_search_model.freezed.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:10 오전
///

@freezed
class SendFriendSearchModel with _$SendFriendSearchModel {
  const factory SendFriendSearchModel({
    required String profileImage,
    required String name,
    required String email,
  }) = _SendFriendSearchModel;

  factory SendFriendSearchModel.fromJson(Map<String, Object?> json) =>
      _$SendFriendSearchModelFromJson(json);
}

