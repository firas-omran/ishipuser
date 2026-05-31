import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

AppStorage appStorage = Get.find();

class AppStorage extends GetxService {
  static AppStorage? _instance;

  AppStorage();

  static GetStorage? _spf;

  AppStorage._();

  static Future init() async {
    await GetStorage.init("app");
    _spf = GetStorage("app");
    Get.put(AppStorage());
  }

  static bool _beforeCheck() {
    if (_spf == null) {
      return true;
    }
    return false;
  }

  bool hasKey(String key) {
    Iterable? keys = getKeys();
    return keys?.contains(key) ?? false;
  }

  Iterable? getKeys() {
    if (_beforeCheck()) return null;
    return _spf?.getKeys<Iterable>().toList();
  }

  get(String key) {
    if (_beforeCheck()) return null;
    return _spf?.read(key);
  }

  String? getString(String key) {
    if (_beforeCheck()) return null;
    return _spf?.read(
      key,
    );
  }

  Future<void>? putString(String key, String value) {
    if (_beforeCheck()) return null;
    return _spf?.write(key, value);
  }

  bool? getBool(String key) {
    if (_beforeCheck()) return null;
    return _spf?.read(key);
  }

  Future<void>? putBool(String key, bool value) {
    if (_beforeCheck()) return null;
    return _spf?.write(key, value);
  }

  int? getInt(String key) {
    if (_beforeCheck()) return null;
    return _spf?.read(key);
  }

  Future<void>? putInt(String key, int value) {
    if (_beforeCheck()) return null;
    return _spf?.write(key, value);
  }

  double? getDouble(String key) {
    if (_beforeCheck()) return null;
    return _spf?.read(key);
  }

  Future<void>? putDouble(String key, double value) {
    if (_beforeCheck()) return null;
    return _spf?.write(key, value);
  }

  List<String>? getStringList(String key) {
    return _spf?.read(key);
  }

  Future<void>? putStringList(String key, List<String> value) {
    if (_beforeCheck()) return null;
    return _spf?.write(key, value);
  }

  dynamic getDynamic(String key) {
    if (_beforeCheck()) return null;
    return _spf?.read(key);
  }

  Future<void>? remove(String key) {
    if (_beforeCheck()) return null;
    return _spf?.remove(key);
  }

  Future<void>? clear() {
    if (_beforeCheck()) return null;
    return _spf?.erase();
  }
}
