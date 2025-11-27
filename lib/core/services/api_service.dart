import 'dart:convert'; // Untuk jsonEncode dan jsonDecode
import 'package:http/http.dart' as http; // Package untuk panggilan API

// Import file konstanta URL yang sudah kita buat
import '../constants/api_endpoints.dart';

class ApiService {

  /// Mengambil data sensor terbaru dari server Render.
  /// [deviceId] adalah ID unik dari perangkat sensor.
  Future<dynamic> getSensorData(String deviceId) async {
    try {
      final url = Uri.parse(ApiEndpoints.getSensorData(deviceId));
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Jika server merespon OK, parse JSON-nya
        return jsonDecode(response.body);
      } else {
        // Jika server error (404, 500, dll), lempar error
        throw Exception('Gagal memuat data sensor: ${response.statusCode}');
      }
    } catch (e) {
      // Menangkap error jaringan (misal: tidak ada internet)
      throw Exception('Error Jaringan: $e');
    }
  }

  /// Mengambil jadwal pakan saat ini dari server Render.
  /// [deviceId] adalah ID unik dari perangkat pakan.
  Future<dynamic> getSchedule(String deviceId) async {
    try {
      final url = Uri.parse(ApiEndpoints.getSchedule(deviceId));
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Gagal memuat jadwal: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error Jaringan: $e');
    }
  }

  /// Mengirim jadwal pakan BARU ke server Render.
  /// [deviceId] adalah ID unik dari perangkat pakan.
  /// [scheduleData] adalah Map, contoh: {'times': ['07:00', '16:00']}
  Future<void> updateSchedule(String deviceId, Map<String, dynamic> scheduleData) async {
    try {
      final url = Uri.parse(ApiEndpoints.updateSchedule(deviceId));

      final response = await http.post(
        url,
        headers: {
          // Memberi tahu server bahwa kita mengirim JSON
          'Content-Type': 'application/json; charset=UTF-8',
        },
        // Mengubah Map Dart menjadi string JSON
        body: jsonEncode(scheduleData),
      );

      if (response.statusCode != 200) {
        // Jika gagal memperbarui, lempar error
        throw Exception('Gagal memperbarui jadwal: ${response.statusCode}');
      }
      // Jika berhasil, tidak perlu mengembalikan apa-apa (void)
    } catch (e) {
      throw Exception('Error Jaringan: $e');
    }
  }

  Future<bool> checkDeviceExists(String deviceId) async {
    try {
      final url = Uri.parse(ApiEndpoints.checkDevice(deviceId));
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Jika 200 OK, perangkat ditemukan
        return true;
      } else if (response.statusCode == 404) {
        // Jika 404, perangkat tidak ditemukan
        return false;
      } else {
        // Error server lain
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      // Error jaringan
      throw Exception('Error Jaringan: $e');
    }
  }
}