import 'package:json_annotation/json_annotation.dart';

part 'send_transfer_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/22
/// Time: 3:11 오후
@JsonSerializable()
class SendTransferModel {
  final String destination;
  final String secretKey;
  final double amount;

  SendTransferModel({required this.destination, required this.secretKey, required this.amount});

  factory SendTransferModel.fromJson(Map<String, dynamic> json) =>
      _$SendTransferModelFromJson(json);

  Map<String, dynamic> toJson() => _$SendTransferModelToJson(this);
}
