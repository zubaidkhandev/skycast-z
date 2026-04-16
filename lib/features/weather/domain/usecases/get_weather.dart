import '../entities/weather.dart';
import '../repositories/weather_repository.dart';

/// Use case to fetch weather for a city.
/// Separation of concerns: the UI calls this use case, which interacts with the repository.
class GetWeather {
  final WeatherRepository repository;

  GetWeather(this.repository);

  Future<Weather> execute(String cityName) {
    return repository.getWeather(cityName);
  }
}
