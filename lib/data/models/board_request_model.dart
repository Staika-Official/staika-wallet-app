import 'package:json_annotation/json_annotation.dart';
part 'board_request_model.g.dart';


/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/06
/// Time: 3:28 오후
@JsonSerializable()
class BoardRequestModel{
  final String boardType;
  final String status;

  BoardRequestModel({
    required this.boardType,
    required this.status,
  });
  factory BoardRequestModel.fromJson(Map<String, dynamic> json) => _$BoardRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$BoardRequestModelToJson(this);
}
