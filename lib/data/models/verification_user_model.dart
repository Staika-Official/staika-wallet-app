import 'package:freezed_annotation/freezed_annotation.dart';

part 'verification_user_model.g.dart';

@JsonSerializable()
class VerificationUserModel {
  String birthday;
  String gender;
  String name;
  String mobileCompany;
  String mobileNumber;

  VerificationUserModel({this.name = '', this.birthday = '', this.gender = '', this.mobileNumber = '', this.mobileCompany = ''});

  Map<String, dynamic> toJson() => _$VerificationUserModelToJson(this);
}
