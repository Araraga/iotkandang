import 'package:equatable/equatable.dart';

abstract class SensorDataState extends Equatable {
  const SensorDataState();

  @override
  List<Object> get props => [];
}

/// State awal, belum ada aksi
class SensorDataInitial extends SensorDataState {}

/// State saat data sedang diambil dari API
class SensorDataLoading extends SensorDataState {}

/// State saat data berhasil dimuat
class SensorDataLoaded extends SensorDataState {
  // Kita harapkan API mengembalikan List (untuk grafik)
  final List<dynamic> sensorDataList;

  const SensorDataLoaded(this.sensorDataList);

  @override
  List<Object> get props => [sensorDataList];
}

/// State saat terjadi kegagalan pengambilan data
class SensorDataError extends SensorDataState {
  final String message;

  const SensorDataError(this.message);

  @override
  List<Object> get props => [message];
}