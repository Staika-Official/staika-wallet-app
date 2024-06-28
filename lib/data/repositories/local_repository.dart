import 'package:hive_flutter/hive_flutter.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/07
/// Time: 10:10 오전
class LocalRepository {
  Future<void> sharedPrefSave({required PrefKey key, required value}) async {
    await SharedPref.getInstance().saveData(key, value);
  }

  Future<String?> sharedPrefLoad({required PrefKey key}) async {
    return await SharedPref.getInstance().loadData(key);
  }

  Future<void> hiveSave({required HiveKey key, String? value}) async {
    final Box box = await Hive.openBox('user');
    await box.put(key.name, value);
  }

  Future<String?> hiveLoad({required HiveKey key}) async {
    final Box box = await Hive.openBox('user');
    String? loadData = await box.get(key.name);
    return loadData;
  }

  void sharedPrefRemove() async {
    SharedPref.getInstance().clearData();
  }

  void hiveRemove() async {
    Hive.deleteFromDisk();
  }

  void removeEntry(PrefKey key) {
    SharedPref.getInstance().removeEntry(key.name);
  }

  Future<void> removeHiveEntry(HiveKey key) async {
    final Box box = await Hive.openBox('user');
    await box.delete(key.name);
  }
}
