import '../../domain/entities/daily_weather.dart';
import '../../domain/entities/farm_location.dart';

sealed class WeatherState {
  WeatherState(this.location);

  final FarmLocation location;
}

class WeatherLoading extends WeatherState {
  WeatherLoading(super.location);
}

class WeatherLoaded extends WeatherState {
  WeatherLoaded(super.location, this.days);

  final List<DailyWeather> days;
}

class WeatherError extends WeatherState {
  WeatherError(super.location, this.message);

  final String message;
}
