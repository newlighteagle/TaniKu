import '../../domain/entities/daily_weather.dart';

class DailyWeatherModel extends DailyWeather {
  const DailyWeatherModel({
    required super.date,
    required super.weatherCode,
    required super.maxTemp,
    required super.minTemp,
    required super.rainChance,
  });

  static List<DailyWeatherModel> listFromJson(Map<String, dynamic> json) {
    final daily = json['daily'] as Map<String, dynamic>;
    final times = daily['time'] as List;
    final codes = daily['weather_code'] as List;
    final maxTemps = daily['temperature_2m_max'] as List;
    final minTemps = daily['temperature_2m_min'] as List;
    final rainChances = daily['precipitation_probability_max'] as List;

    return [
      for (var i = 0; i < times.length; i++)
        DailyWeatherModel(
          date: DateTime.parse(times[i] as String),
          weatherCode: (codes[i] as num).toInt(),
          maxTemp: (maxTemps[i] as num).toDouble(),
          minTemp: (minTemps[i] as num).toDouble(),
          rainChance: (rainChances[i] as num? ?? 0).toInt(),
        ),
    ];
  }
}
