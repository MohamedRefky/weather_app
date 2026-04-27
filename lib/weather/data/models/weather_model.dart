import 'package:weather/weather/domain/entities/weather.dart';

class WeatherModel extends Weather {
  WeatherModel({
    required super.id,
    required super.pressure,
    required super.main,
    required super.description,
    required super.cityName,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) => WeatherModel(
    cityName: json['name'],
    id: json['id'],
    pressure: json['main']['pressure'],
    main: json['weather'][0]['main'],
    description: json['weather'][0]['description'],
  );
}
