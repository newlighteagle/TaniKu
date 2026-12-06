import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../injection.dart';
import '../../domain/entities/daily_weather.dart';
import '../../domain/entities/farm_location.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../bloc/weather_state.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<WeatherBloc>()..add(WeatherRequested(farmLocations.first)),
      child: Scaffold(
        appBar: AppBar(title: const Text('Prakiraan Cuaca')),
        body: BlocBuilder<WeatherBloc, WeatherState>(
          builder: (context, state) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: DropdownButton<FarmLocation>(
                    value: state.location,
                    isExpanded: true,
                    items: [
                      for (final location in farmLocations)
                        DropdownMenuItem(
                          value: location,
                          child: Text('Kabupaten ${location.name}'),
                        ),
                    ],
                    onChanged: (location) {
                      if (location == null) return;
                      context.read<WeatherBloc>().add(
                        WeatherRequested(location),
                      );
                    },
                  ),
                ),
                Expanded(child: _buildBody(context, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WeatherState state) {
    switch (state) {
      case WeatherLoading():
        return const Center(child: CircularProgressIndicator());
      case WeatherError():
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off, size: 48),
                const SizedBox(height: 12),
                Text(state.message, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => context.read<WeatherBloc>().add(
                    WeatherRequested(state.location),
                  ),
                  child: const Text('Coba lagi'),
                ),
              ],
            ),
          ),
        );
      case WeatherLoaded():
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: state.days.length,
          itemBuilder: (context, index) =>
              _DayCard(day: state.days[index], isToday: index == 0),
        );
    }
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.day, required this.isToday});

  final DailyWeather day;
  final bool isToday;

  static const _dayNames = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

  IconData get _icon => switch (day.weatherCode) {
    0 => Icons.wb_sunny,
    1 || 2 || 3 => Icons.cloud,
    45 || 48 => Icons.foggy,
    >= 95 => Icons.thunderstorm,
    >= 51 => Icons.water_drop,
    _ => Icons.help_outline,
  };

  @override
  Widget build(BuildContext context) {
    final date = day.date;
    final dayName = isToday ? 'Hari ini' : _dayNames[date.weekday - 1];

    return Card(
      child: ListTile(
        leading: Icon(
          _icon,
          size: 36,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text('$dayName, ${date.day}/${date.month} · ${day.label}'),
        subtitle: Text(
          '${day.minTemp.round()}–${day.maxTemp.round()}°C · '
          'Peluang hujan ${day.rainChance}%\n${day.advice}',
        ),
        isThreeLine: true,
      ),
    );
  }
}
