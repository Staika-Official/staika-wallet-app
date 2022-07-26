import 'package:json_annotation/json_annotation.dart';
part 'member_user_model.g.dart';

@JsonSerializable()
class MemberUserModel {
  int id;
  String email;
  String nickname;
  String phone;
  String profileImageUrl;
  String provider;
  String userCode;
  bool marketingChecked;
  bool alarmEvent;
  bool alarmTransaction;

  MemberUserModel({
    required this.id,
    this.email = '',
    this.nickname = '',
    this.phone = '',
    this.profileImageUrl = '',
    this.provider = '',
    this.userCode = '',
    this.marketingChecked = true,
    this.alarmEvent = true,
    this.alarmTransaction = true,
  });

  factory MemberUserModel.fromJson(Map<String, dynamic> json) => _$MemberUserModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberUserModelToJson(this);
}
