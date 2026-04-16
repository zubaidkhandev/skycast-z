import 'package:equatable/equatable.dart';
import 'forecast_hourly.dart';

/// Represents a single day's forecast summary in the domain layer.
class ForecastDay extends Equatable {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final String condition;
  final String description;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final String iconCode;
  final List<ForecastHourly> hourlyForecast;

  const ForecastDay({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.iconCode,
    required this.hourlyForecast,
  });

  @override
  List<Object?> get props => [
        date,
        maxTemp,
        minTemp,
        condition,
        description,
        humidity,
        windSpeed,
        pressure,
        iconCode,
        hourlyForecast,
      ];
}
