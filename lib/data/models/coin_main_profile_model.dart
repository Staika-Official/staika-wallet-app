import 'package:freezed_annotation/freezed_annotation.dart';

part 'coin_main_profile_model.g.dart';
part 'coin_main_profile_model.freezed.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/07
/// Time: 4:00 오후
///
///
@freezed
class CoinMainProfileModel with _$CoinMainProfileModel {

  const factory CoinMainProfileModel({required String profileName, required String profileImage, required String currentPrice}) = _CoinMainProfileModel;
  factory CoinMainProfileModel.fromJson(Map<String, Object?> json) => _$CoinMainProfileModelFromJson(json);

}