import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entities/wallet_entity.dart';
part 'test_model.freezed.dart';
part 'test_model.g.dart';



/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/07
/// Time: 4:48 오후
@Freezed()
class TestModel extends WalletEntity with _$TestModel {

  const factory TestModel({
    required String name,
    required String price,
    required String unit,
    required String nameIcon,
    required String exchange,
    required bool isNew,
    required String currentExchange ,
    required String stateRate,
    required bool isUp,
  }) = _TestModel;

      factory TestModel.fromJson(Map<String, Object?> json)
      => _$TestModelFromJson(json);
  // @Implements<WalletEntity>()
  // factory TestModel.model({
  //   required String name,
  //   required String price,
  //   required String unit,
  //   required String nameIcon,
  //   required String exchange,}) = WalletTestModel;

}

