import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/storage_service.dart';

// Impor Cubit & State untuk halaman ini
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_state.dart';

// Impor halaman dan widget lain
import '../../1_provisioning/view/provision_page.dart';
import '../widgets/sensor_card.dart';
// TODO: Buat PakanCard
// import '../widgets/pakan_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Menyediakan Cubit untuk halaman ini
    return BlocProvider(
      create: (context) => DashboardCubit(
        // 'read' akan berhasil karena app_view.dart sudah menyediakan ini
        storageService: context.read<StorageService>(),
      )..checkDevices(), // Langsung cek perangkat apa yang terdaftar
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Kita 'watch' agar UI otomatis update saat daftar perangkat berubah
    final state = context.watch<DashboardCubit>().state;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Maggenzim IoT Kandang',
          style: TextStyle(
            color: AppColors.primary, // Menggunakan warna primer tema (hijau)
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          // Tombol Reset/Logout
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.statusDanger),
            tooltip: 'Reset Aplikasi',
            onPressed: () {
              // Panggil cubit untuk menghapus data & refresh UI
              context.read<DashboardCubit>().clearAllDevices();
            },
          ),
        ],
      ),

      // Tombol Tambah Perangkat
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Pindah ke halaman input kode
          Navigator.of(context)
              .push(MaterialPageRoute(
              builder: (_) => const ProvisionPage()))
              .then((_) {
            // Setelah kembali dari hal. input, cek ulang perangkat
            // Ini akan otomatis me-refresh beranda
            context.read<DashboardCubit>().checkDevices();
          });
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),

      // Badan Utama
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {

          // 1. State Loading Awal
          if (state is DashboardLoading || state is DashboardInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          // 2. State Loaded (Sudah dicek)
          if (state is DashboardLoaded) {

            // Cek apakah ada perangkat
            if (!state.hasSensorDevice && !state.hasPakanDevice) {
              // Tampilan KOSONG
              return const Center(
                child: Text(
                  'Belum ada perangkat terhubung.\nTekan tombol (+) untuk menambah.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                ),
              );
            }

            // Tampilan ISI (ada perangkat)
            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // Tampilkan Kartu Sensor jika ada
                if (state.hasSensorDevice)
                  const SensorCard(), // Memanggil SensorCard yang "hidup"

                const SizedBox(height: 16),

                // Tampilkan Kartu Pakan jika ada
                if (state.hasPakanDevice)
                  const Text("TODO: Tampilkan PakanCard di sini"),
                // TODO: Ganti Text di atas dengan:
                // PakanCard(),
              ],
            );
          }

          // 3. State Error (Jarang terjadi)
          return const Center(
            child: Text(
              'Gagal memuat status perangkat.',
              style: TextStyle(color: AppColors.statusDanger),
            ),
          );
        },
      ),
    );
  }
}