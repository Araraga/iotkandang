class ApiEndpoints {
  // --- KONFIGURASI BASE URL ---
  // PENTING: Jangan pakai 'https://' di sini, karena akan ditambahkan di bawah.
  // Ganti dengan domain Render Anda yang sebenarnya jika berbeda.
  static const String baseUrl = "maggenzimiot.onrender.com";

  // =====================================================
  // --- API SENSOR (GET) ---
  // =====================================================
  /// URL untuk mengambil data sensor terbaru.
  /// Output: https://smartkandangiot.onrender.com/api/sensor-data?id=SENSOR-A1B2C3
  static String getSensorData(String deviceId) {
    return "https://$baseUrl/api/sensor-data?id=$deviceId";
  }

  // =====================================================
  // --- API JADWAL PAKAN (GET & POST) ---
  // =====================================================
  /// URL untuk mengambil jadwal pakan saat ini.
  /// Output: https://smartkandangiot.onrender.com/api/schedule?id=PAKAN-D4E5F6
  static String getSchedule(String deviceId) {
    return "https://$baseUrl/api/schedule?id=$deviceId";
  }

  /// URL untuk mengirim (update) jadwal pakan baru.
  /// Output sama dengan getSchedule, tapi digunakan dengan method POST.
  static String updateSchedule(String deviceId) {
    return "https://$baseUrl/api/schedule?id=$deviceId";
  }

  static String checkDevice(String deviceId) {
    return "https://$baseUrl/api/check-device?id=$deviceId";
  }
}