import 'package:flutter/material.dart';
import 'package:weather/weather/data/data%20source/remote_data_source.dart';
import 'package:weather/weather/domain/entities/weather.dart';
import 'package:weather/weather/domain/repository/base_weather_repository.dart';
import 'package:weather/weather/domain/usecase/get_weather_by_country_name.dart';

import 'weather/data/repository/weather_repository.dart';

void main() async {
  BaseRemoteDataSource baseRemoteDataSource = RemoteDataSource();
  BaseWeatherRepository baseWeatherRepository = WeatherRepository(
    baseRemoteDataSource,
  );

  await GetWeatherByCountryName(baseWeatherRepository).execute('cairo');
  Weather weather = await GetWeatherByCountryName(
    baseWeatherRepository,
  ).execute('Egypt');
  print(weather.description);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
