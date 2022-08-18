import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/11
/// Time: 1:42 오후
abstract class BaseUseCase {
  late NetworkDataHelper _helper;
  late Function(String message , {ErrorViewType type}) _errorMessage;

  setNetWorkDataHelper(NetworkDataHelper helper){
    _helper = helper;
  }
  setErrorMessage(Function(String message , {ErrorViewType type}) f ){
    _errorMessage = f;
  }
  NetworkDataHelper getNetWorkHelper(){
    return _helper;
  }
  sendErrorMessage(String message , {ErrorViewType type = ErrorViewType.confirm}){
    _errorMessage(message,type: type);
  }
}