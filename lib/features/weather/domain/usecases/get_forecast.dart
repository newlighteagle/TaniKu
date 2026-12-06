import '../entities/daily_weather.dart';
import '../entities/farm_location.dart';
import '../repositories/weather_repository.dart';

class GetForecast {
  const GetForecast(this.repository);

  final WeatherRepository repository;

  Future<List<DailyWeather>> call(FarmLocation location) =>
      repository.getForecast(location);
}
