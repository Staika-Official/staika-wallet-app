import 'package:json_annotation/json_annotation.dart';
part 'member_update_model.g.dart';

@JsonSerializable()
class MemberUpdateModel {
  int id;
  bool? alarmEvent;
  bool? alarmTransaction;
  String? email;
  String? nickname;
  String? profileImageUrl;

  MemberUpdateModel({
    required this.id,
    this.alarmEvent,
    this.alarmTransaction,
    this.email,
    this.nickname,
    this.profileImageUrl,
  });

  factory MemberUpdateModel.fromJson(Map<String, dynamic> json) => _$MemberUpdateModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberUpdateModelToJson(this);
}
