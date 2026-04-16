import '../entities/weather.dart';
import '../repositories/weather_repository.dart';

class GetWeatherByLocation {
  final WeatherRepository repository;

  GetWeatherByLocation(this.repository);

  Future<Weather> execute(double lat, double lon) async {
    return await repository.getWeatherByLocation(lat, lon);
  }
}
