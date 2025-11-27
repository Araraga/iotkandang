import 'package:bloc/bloc.dart';
import 'dashboard_state.dart'; // Import file state di atas
import '../../../core/services/storage_service.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final StorageService _storageService;

  /// Constructor untuk menerima 'StorageService' yang di-inject
  DashboardCubit({required StorageService storageService})
      : _storageService = storageService,
        super(DashboardInitial());

  /// Fungsi untuk mengecek perangkat apa saja yang terdaftar
  Future<void> checkDevices() async {
    try {
      // 1. Tampilkan loading
      emit(DashboardLoading());

      // 2. Cek SharedPreferences
      final sensorId = _storageService.getSensorId();
      final pakanId = _storageService.getPakanId();

      // 3. Kirim state Loaded dengan hasilnya (true/false)
      emit(DashboardLoaded(
        hasSensorDevice: sensorId != null && sensorId.isNotEmpty,
        hasPakanDevice: pakanId != null && pakanId.isNotEmpty,
      ));
    } catch (e) {
      // Jika error (misal SharedPreferences gagal), anggap belum ada perangkat
      emit(const DashboardLoaded(
        hasSensorDevice: false,
        hasPakanDevice: false,
      ));
    }
  }

  /// Fungsi untuk menghapus semua perangkat (logout) dan refresh UI
  Future<void> clearAllDevices() async {
    try {
      emit(DashboardLoading());
      await _storageService.clearDeviceIds();

      // Kirim state baru (kosong)
      emit(const DashboardLoaded(
        hasSensorDevice: false,
        hasPakanDevice: false,
      ));
    } catch (e) {
      emit(const DashboardLoaded(
        hasSensorDevice: false,
        hasPakanDevice: false,
      ));
    }
  }
}