import 'package:equatable/equatable.dart';

// Induk abstract class
abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

/// State awal, belum dicek
class DashboardInitial extends DashboardState {}

/// State saat sedang mengecek SharedPreferences
class DashboardLoading extends DashboardState {}

/// State sukses, sudah tahu perangkat apa saja yang ada
class DashboardLoaded extends DashboardState {
  final bool hasSensorDevice;
  final bool hasPakanDevice;

  const DashboardLoaded({
    required this.hasSensorDevice,
    required this.hasPakanDevice,
  });

  @override
  List<Object> get props => [hasSensorDevice, hasPakanDevice];
}