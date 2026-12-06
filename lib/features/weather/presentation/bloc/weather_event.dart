import '../../domain/entities/farm_location.dart';

sealed class WeatherEvent {}

class WeatherRequested extends WeatherEvent {
  WeatherRequested(this.location);

  final FarmLocation location;
}
