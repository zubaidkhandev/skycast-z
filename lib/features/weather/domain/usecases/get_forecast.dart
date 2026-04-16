import '../entities/forecast_day.dart';
import '../repositories/weather_repository.dart';

/// Use case to fetch weather forecast for a city.
class GetForecast {
  final WeatherRepository repository;

  GetForecast(this.repository);

  Future<List<ForecastDay>> execute(String cityName) {
    return repository.getForecast(cityName);
  }
}
