import '../entities/daily_weather.dart';
import '../entities/farm_location.dart';

abstract class WeatherRepository {
  Future<List<DailyWeather>> getForecast(FarmLocation location);
}
