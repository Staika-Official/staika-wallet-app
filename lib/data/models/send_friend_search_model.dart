
import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/data/models/send_base_favorite_model.dart';

part 'send_friend_search_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:10 오전
///

@JsonSerializable()
class SendFriendSearchModel  extends SendBaseFavoriteModel{
  SendFriendSearchModel({
    required super.idx,
    super.viewType = 3,
    super.profileImage = '',
    required super.memberName,
    required super.address,
    required super.memberEmail,
    super.isFavorite = false,
  });

  factory SendFriendSearchModel.fromJson(Map<String, dynamic> json) =>
      _$SendFriendSearchModelFromJson(json);

}
