class DailyWeather {
  const DailyWeather({
    required this.date,
    required this.weatherCode,
    required this.maxTemp,
    required this.minTemp,
    required this.rainChance,
  });

  final DateTime date;
  final int weatherCode;
  final double maxTemp;
  final double minTemp;
  final int rainChance;

  String get label => switch (weatherCode) {
    0 => 'Cerah',
    1 || 2 || 3 => 'Berawan',
    45 || 48 => 'Berkabut',
    >= 51 && <= 57 => 'Gerimis',
    >= 61 && <= 67 => 'Hujan',
    >= 80 && <= 82 => 'Hujan lokal',
    >= 95 => 'Badai petir',
    _ => 'Tidak diketahui',
  };

  String get advice {
    if (rainChance >= 70) {
      return 'Peluang hujan tinggi. Tunda pemupukan dan penyemprotan.';
    }
    if (rainChance >= 40) {
      return 'Cuaca tidak menentu. Pantau langit sebelum ke ladang.';
    }
    return 'Cuaca mendukung untuk menyemprot, memupuk, atau panen.';
  }
}
