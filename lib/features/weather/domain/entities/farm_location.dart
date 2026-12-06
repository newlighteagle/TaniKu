class FarmLocation {
  const FarmLocation({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  final String name;
  final double latitude;
  final double longitude;
}

const farmLocations = [
  FarmLocation(name: 'Bogor', latitude: -6.5971, longitude: 106.8060),
  FarmLocation(name: 'Garut', latitude: -7.2279, longitude: 107.9087),
  FarmLocation(name: 'Brebes', latitude: -6.8721, longitude: 109.0414),
  FarmLocation(name: 'Malang', latitude: -7.9666, longitude: 112.6326),
  FarmLocation(name: 'Karo', latitude: 3.1001, longitude: 98.4908),
  FarmLocation(name: 'Gowa', latitude: -5.2069, longitude: 119.4500),
];
