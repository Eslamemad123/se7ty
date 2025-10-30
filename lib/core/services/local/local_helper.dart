import 'package:se7ty/features/Auth/data/model/patient_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalHelper {
  static late SharedPreferences pref;

  static String kIsOnBoardingShown = 'isOnBoardingShown';
  static String kUserId = 'kUserId';
  static String KPatient = 'KPatient';

  static init() async {
    pref = await SharedPreferences.getInstance();
  }

  static isOnBoardingShown(bool isShown) async {
    await setData(kIsOnBoardingShown, isShown);
  }

  static bool? getIsOnBoardingShown() {
    return getData(kIsOnBoardingShown);
  }

  static setUserId(String uid) async {
    await setData(kUserId, uid);
  }

  static String? getUserId() {
    return getData(kUserId);
  }

  static setPatient(PatientModel patient) async {
    await setData(KPatient, patient);
  }

  static PatientModel? getPatient() {
    return getData(KPatient);
  }

  static setData(String key, dynamic value) {
    if (value is int) {
      pref.setInt(key, value);
    } else if (value is bool) {
      pref.setBool(key, value);
    } else if (value is String) {
      pref.setString(key, value);
    } else if (value is double) {
      pref.setDouble(key, value);
    } else if (value is List<String>) {
      pref.setStringList(key, value);
    }
  }

  static dynamic getData(String key) {
    return pref.get(key);
  }

  static Future<bool> clear() {
    return pref.clear();
  }

  static Future<bool> remove(String key) {
    return pref.remove(key);
  }
}
