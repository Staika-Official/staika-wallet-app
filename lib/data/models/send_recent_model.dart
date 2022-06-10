import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/domain/entities/send_recent_entity.dart';

part 'send_recent_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:45 오전
///
@JsonSerializable()
class SendRecentModel extends SendRecentEntity {
  SendRecentModel(
      {required super.viewType,
      super.address = '',
      super.profile = '',
      super.name = '',
      super.email = ''});

  factory SendRecentModel.fromJson(Map<String, Object?> json) =>
      _$SendRecentModelFromJson(json);
}
