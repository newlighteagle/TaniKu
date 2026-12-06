import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/farm_location.dart';
import '../../domain/usecases/get_forecast.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc(this.getForecast) : super(WeatherLoading(farmLocations.first)) {
    on<WeatherRequested>((event, emit) async {
      emit(WeatherLoading(event.location));
      try {
        final days = await getForecast(event.location);
        emit(WeatherLoaded(event.location, days));
      } catch (e) {
        emit(
          WeatherError(
            event.location,
            e.toString().replaceFirst('Exception: ', ''),
          ),
        );
      }
    });
  }

  final GetForecast getForecast;
}
