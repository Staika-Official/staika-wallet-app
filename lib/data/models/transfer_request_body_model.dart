import 'package:json_annotation/json_annotation.dart';

part 'transfer_request_body_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TransferRequestBodyModel {
  String? type;
  double? uiAmount;
  int? fee;
  String? encodedTransaction;

  TransferRequestBodyModel({
    this.type,
    this.uiAmount,
    this.fee,
    this.encodedTransaction,
  });

  factory TransferRequestBodyModel.fromJson(Map<String, dynamic> json) => _$TransferRequestBodyModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransferRequestBodyModelToJson(this);
}
