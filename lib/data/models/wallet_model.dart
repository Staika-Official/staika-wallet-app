import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_model.freezed.dart';
part 'wallet_model.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:23 오전
///
@freezed
class WalletModel with _$WalletModel {
  const factory WalletModel(
      {@Default('') String name,
      @Default('') String nameIcon,
      @Default('') String price,
      @Default('') String exchange,
      @Default('') String unit,
      @Default(false) bool isNew,
      @Default('') String currentExchange,
      @Default('') String stateRate,
      @Default(false) bool isUp}) = _WalletModel;

  factory WalletModel.fromJson(Map<String, Object?> json) =>
      _$WalletModelFromJson(json);
}
