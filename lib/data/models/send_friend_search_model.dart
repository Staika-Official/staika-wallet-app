import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/domain/entities/send_friend_search_entity.dart';
part 'send_friend_search_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:10 오전
///
@JsonSerializable()
class SendFriendSearchModel extends SendFriendSearchEntity {
  SendFriendSearchModel({
    required super.profileImage,
    required super.name,
    required super.email,
  });

  factory SendFriendSearchModel.fromJson(Map<String, Object?> json) =>
      _$SendFriendSearchModelFromJson(json);
}
