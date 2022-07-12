import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/11
/// Time: 1:42 오후
abstract class BaseUseCase {
  late NetworkDataHelper helper;

  setNetWorkDataHelper(NetworkDataHelper helper){
    this.helper = helper;
  }
}