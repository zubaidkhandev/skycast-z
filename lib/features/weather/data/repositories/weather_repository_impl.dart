import '../../domain/entities/forecast_day.dart';
import '../../domain/entities/weather.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_data_source.dart';

/// Concrete implementation of the WeatherRepository.
/// This implementation fetches data from the remote data source.
class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Weather> getWeather(String cityName) async {
    return await remoteDataSource.getWeather(cityName);
  }

  @override
  Future<List<ForecastDay>> getForecast(String cityName) async {
    return await remoteDataSource.getForecast(cityName);
  }

  @override
  Future<Weather> getWeatherByLocation(double lat, double lon) async {
    return await remoteDataSource.getWeatherByLocation(lat, lon);
  }

  @override
  Future<List<ForecastDay>> getForecastByLocation(double lat, double lon) async {
    return await remoteDataSource.getForecastByLocation(lat, lon);
  }
}
