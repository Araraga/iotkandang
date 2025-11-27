import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smartiot/features/2_dashboard/view/home_page.dart';

// Import service yang kita buat di main.dart
import 'main.dart';
import 'core/services/api_service.dart';
import 'core/services/storage_service.dart';

// Import konstanta dan halaman utama
import 'core/constants/app_colors.dart';
import 'features/2_dashboard/view/home_page.dart'; // Halaman Beranda

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    // --- PERBAIKAN UTAMA DI SINI ---
    // 'Provider' sekarang membungkus 'MaterialApp'
    // Ini memastikan semua rute (termasuk Navigator.push)
    // dapat mengakses service.
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(
          value: apiService,
        ),
        RepositoryProvider.value(
          value: storageService,
        ),
      ],
      child: MaterialApp(
        title: 'Smart Kandang IoT',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.teal,
          scaffoldBackgroundColor: AppColors.background,
          cardColor: AppColors.card,
          appBarTheme: const AppBarTheme(
            elevation: 0,
            backgroundColor: AppColors.card,
            centerTitle: true,
          ),
        ),
        // 'home' sekarang hanya menunjuk ke DashboardPage
        home: const HomePage(),
      ),
    );
  }
}