import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/data/models/send_base_favorite_model.dart';

part 'send_recent_model.g.dart';


/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:45 오전
///
///

@JsonSerializable()
class SendRecentModel extends SendBaseFavoriteModel{
  int viewType;

  SendRecentModel({
    required super.idx,
    required this.viewType,
    super.address = '',
    super.profileImage = '',
    super.memberName = '',
    super.memberEmail = '',
    super.isFavorite = false,
  });

  factory SendRecentModel.fromJson(Map<String, Object?> json) =>
      _$SendRecentModelFromJson(json);
}

