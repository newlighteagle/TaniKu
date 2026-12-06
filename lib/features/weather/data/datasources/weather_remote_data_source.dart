import 'package:dio/dio.dart';

import '../../domain/entities/farm_location.dart';
import '../models/daily_weather_model.dart';

class WeatherRemoteDataSource {
  const WeatherRemoteDataSource(this.dio);

  final Dio dio;

  Future<List<DailyWeatherModel>> getForecast(FarmLocation location) async {
    final response = await dio.get(
      '/forecast',
      queryParameters: {
        'latitude': location.latitude,
        'longitude': location.longitude,
        'daily':
            'weather_code,temperature_2m_max,temperature_2m_min,'
            'precipitation_probability_max',
        'timezone': 'Asia/Jakarta',
      },
    );
    return DailyWeatherModel.listFromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
