import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyLichSu = 'danh_sach_lich_su';


  static Future<void> luuLichSu(List<String> list) async {
    final prefs = await SharedPreferences.getInstance();

    if (list.length > 50) {
      list = list.sublist(list.length - 50);
    }
    await prefs.setStringList(_keyLichSu, list);
  }


  static Future<List<String>> docLichSu() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyLichSu) ?? [];
  }


  static Future<void> xoaHetLichSu() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyLichSu);
  }
}