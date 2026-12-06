import 'package:dio/dio.dart';

import '../../domain/entities/daily_weather.dart';
import '../../domain/entities/farm_location.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_data_source.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  const WeatherRepositoryImpl(this.remoteDataSource);

  final WeatherRemoteDataSource remoteDataSource;

  @override
  Future<List<DailyWeather>> getForecast(FarmLocation location) async {
    try {
      return await remoteDataSource.getForecast(location);
    } on DioException {
      throw Exception('Gagal memuat cuaca. Periksa koneksi internet.');
    }
  }
}
