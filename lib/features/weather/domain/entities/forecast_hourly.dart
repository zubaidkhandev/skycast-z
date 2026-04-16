import 'package:equatable/equatable.dart';

/// Represents a single hourly forecast segment in the domain layer.
class ForecastHourly extends Equatable {
  final DateTime time;
  final double temp;
  final String condition;
  final String iconCode;
  final double pop; // Probability of precipitation (0.0 to 1.0)

  const ForecastHourly({
    required this.time,
    required this.temp,
    required this.condition,
    required this.iconCode,
    required this.pop,
  });

  @override
  List<Object?> get props => [time, temp, condition, iconCode, pop];
}
