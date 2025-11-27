import 'dart:async'; // <-- TAMBAHKAN INI
import 'package:bloc/bloc.dart';
import 'sensor_data_state.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/storage_service.dart';

class SensorDataCubit extends Cubit<SensorDataState> {
  final ApiService _apiService;
  final StorageService _storageService;
  Timer? _timer; // <-- TAMBAHKAN INI

  SensorDataCubit({
    required ApiService apiService,
    required StorageService storageService,
  })  : _apiService = apiService,
        _storageService = storageService,
        super(SensorDataInitial()) {

    // --- [PERUBAHAN UTAMA] ---
    // Panggil data pertama kali
    fetchSensorData();

    // Setel timer untuk auto-refresh setiap 10 detik
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      // Jangan fetch jika sedang loading
      if (state is! SensorDataLoading) {
        fetchSensorData();
      }
    });
    // -------------------------
  }

  // [TAMBAHAN] Hentikan timer saat cubit ditutup
  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  /// Fungsi utama untuk mengambil data sensor dari API Render
  Future<void> fetchSensorData() async {
    try {
      // Hanya tampilkan loading saat pertama kali
      if (state is SensorDataInitial) {
        emit(SensorDataLoading());
      }

      final sensorId = _storageService.getSensorId();
      if (sensorId == null || sensorId.isEmpty) {
        emit(const SensorDataError(
            'ID Perangkat Sensor tidak ditemukan di Storage.'));
        return;
      }

      final data = await _apiService.getSensorData(sensorId);

      if (data is List && data.isNotEmpty) {
        emit(SensorDataLoaded(data));
      } else {
        emit(const SensorDataError('Belum ada data terekam untuk ID ini.'));
      }

    } catch (e) {
      emit(SensorDataError(e.toString()));
    }
  }
}