import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/repositories/local_repository.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/07
/// Time: 10:08 오전
///
class LocalSaveUseCase{

final LocalRepository _localRepository = LocalRepository();


  void saveData({required PrefKey key , required value}){
    _localRepository.sharedPrefSave(key: key, value: value);
  }
  Future<String?> loadData({required PrefKey key}){
    return _localRepository.sharedPrefLoad(key: key);
  }

}
