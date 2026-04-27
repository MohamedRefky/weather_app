abstract class Weather {
  Weather({
    required this.id,
    required this.pressure,
    required this.main,
    required this.description,
    required this.cityName,
  });
  final int id;
  final int pressure;
  final String main;
  final String description;
  final String cityName;
}
