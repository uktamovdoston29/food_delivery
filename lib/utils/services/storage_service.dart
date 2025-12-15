import 'package:get_storage/get_storage.dart';

class StorageService {
  // * Obyekt -> 3 function -> 1 yozish 2 o‘chirish 3 o‘qish

  static Future<void> writeData({
    required String key,
    required dynamic value,
  }) async {
    try {
      print('Maʼlumot yozildi $value va kalit $key');
      await GetStorage().write(key, value);
    } catch (e) {
      print('Cache ga yozishda xatolik $e');
    }
  }

  static Future<void> removeData({
    required String key,
  }) async {
    try {
      await GetStorage().remove(key);
    } catch (e) {
      print('Cache ga o‘chirishda xatolik $e');
    }
  }

  static dynamic readData({
    required String key,
  }) {
    return GetStorage().read(key);
  }
}
