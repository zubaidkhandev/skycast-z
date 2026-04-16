import '../entities/forecast_day.dart';
import '../entities/weather.dart';

/// Abstract interface for the Weather Repository.
/// This defines the contract for fetching weather data.
abstract class WeatherRepository {
  /// Fetches weather for a specific city name.
  Future<Weather> getWeather(String cityName);

  /// Fetches a multi-day forecast for a specific city name.
  Future<List<ForecastDay>> getForecast(String cityName);

  /// Fetches weather for a specific location.
  Future<Weather> getWeatherByLocation(double lat, double lon);

  /// Fetches a multi-day forecast for a specific location.
  Future<List<ForecastDay>> getForecastByLocation(double lat, double lon);
}
