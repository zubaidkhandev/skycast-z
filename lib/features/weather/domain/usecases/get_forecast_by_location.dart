import '../entities/forecast_day.dart';
import '../repositories/weather_repository.dart';

class GetForecastByLocation {
  final WeatherRepository repository;

  GetForecastByLocation(this.repository);

  Future<List<ForecastDay>> execute(double lat, double lon) async {
    return await repository.getForecastByLocation(lat, lon);
  }
}
