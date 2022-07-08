import 'package:hive_flutter/hive_flutter.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/07
/// Time: 10:10 오전
class LocalRepository {
  void sharedPrefSave({required PrefKey key, required value}) {
    SharedPref.getInstance().saveData(key, value);
  }

  Future<String?> sharedPrefLoad({required PrefKey key}) async {
    return await SharedPref.getInstance().loadData(key);
  }

  void hiveSave({required HiveKey key, required String value}) async {
    final LazyBox box = await Hive.openLazyBox('user');
    box.put(key.name, value);
  }

  Future<String> hiveLoad({required HiveKey key}) async {
    final Box box = await Hive.openBox('user');
    return box.get(key.name);
  }
  void sharedPrefRemove() async{
    SharedPref.getInstance().clearData();
  }
  void hiveRemove() async{
    Hive.deleteFromDisk();
  }
}
