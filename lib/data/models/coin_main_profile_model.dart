import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entities/coin_main_profile_entity.dart';
part 'coin_main_profile_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/07
/// Time: 4:00 오후
///
@JsonSerializable()
class CoinMainProfileModel extends CoinMainProfileEntity {

  CoinMainProfileModel({required super.profileName, required super.profileImage, required super.currentPrice});
  factory CoinMainProfileModel.fromJson(Map<String, Object?> json) => _$CoinMainProfileModelFromJson(json);
}