import 'package:weather/weather/data/data%20source/remote_data_source.dart';
import 'package:weather/weather/domain/entities/weather.dart';
import 'package:weather/weather/domain/repository/base_weather_repository.dart';

class WeatherRepository implements BaseWeatherRepository {
  WeatherRepository(this.baseRemoteDataSource);
  final BaseRemoteDataSource baseRemoteDataSource;

  @override
  Future<Weather> getWeatherByCityName(String cityName) async {
    return (await baseRemoteDataSource.getWeatherByCountryName(cityName))!;
  }
}
