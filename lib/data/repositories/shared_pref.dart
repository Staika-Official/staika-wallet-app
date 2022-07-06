import 'package:shared_preferences/shared_preferences.dart';

enum PrefKey {
  fcmToken, accessToken, refreshToken,
}

extension PrefKeyName on PrefKey {
  String get name{
    switch(this){
      case PrefKey.fcmToken:
        return 'FCM_TOKEN';
      case PrefKey.accessToken:
        return 'ACCESS_TOKEN';
      case PrefKey.refreshToken:
        return 'REFRESH_TOKEN';
    }
  }
}

class SharedPref{
  SharedPreferences? _prefs;

  static SharedPref? _instance;
  SharedPref._();

  static SharedPref getInstance(){
    _instance ??= SharedPref._();
    return _instance!;
  }

  Future<bool> saveData(PrefKey key, dynamic value) async{
    _prefs ??= await SharedPreferences.getInstance();

    bool result = false;
    if(value is int){
      result = await _prefs!.setInt(key.name, value);
    }else if(value is bool){
      result = await _prefs!.setBool(key.name, value);
    }else if(value is double){
      result = await _prefs!.setDouble(key.name, value);
    }else if(value is String){
      result = await _prefs!.setString(key.name, value);
    }else if(value is List<String>){
      result = await _prefs!.setStringList(key.name, value);
    }
    return result;
  }

  Future<String?> loadData(PrefKey key) async{
    _prefs ??= await SharedPreferences.getInstance();
    return (_prefs!.get(key.name) as String?);
  }
}