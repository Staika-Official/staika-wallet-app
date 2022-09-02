import 'package:freezed_annotation/freezed_annotation.dart';

part 'verification_sms_model.g.dart';

@JsonSerializable()
class VerificationSMSModel {
  final int requestId;
  final String code;


  VerificationSMSModel({required this.requestId, required this.code});

  Map<String, dynamic> toJson() => _$VerificationSMSModelToJson(this);
}
