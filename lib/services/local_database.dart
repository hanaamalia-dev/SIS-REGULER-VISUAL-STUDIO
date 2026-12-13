import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Penyimpanan lokal: device_id untuk aturan single-device.
class LocalDatabase {
  static Future<String> deviceId() async {
    final p = await SharedPreferences.getInstance();
    var id = p.getString('device_id');
    if (id == null) {
      id = const Uuid().v4();
      await p.setString('device_id', id);
    }
    return id;
  }
}
