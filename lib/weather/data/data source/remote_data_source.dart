import 'package:dio/dio.dart';
import 'package:weather/core/utils/constance.dart';
import 'package:weather/weather/data/models/weather_model.dart';

abstract class BaseRemoteDataSource {
  Future<WeatherModel?> getWeatherByCountryName(String cityName);
}

class RemoteDataSource implements BaseRemoteDataSource {
  @override
  Future<WeatherModel?> getWeatherByCountryName(String cityName) async {
    final dio = Dio();
    try {
      var response = await dio.get(
        '${Constance.baseUrl}/weather?q=$cityName&appid=${Constance.apiKey}',
      );
      print(response.data);
      return WeatherModel.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }
}
