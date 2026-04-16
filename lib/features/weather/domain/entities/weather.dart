import 'package:equatable/equatable.dart';

/// Represents the core weather data used in the application.
/// This is a Domain Entity, independent of any data source.
class Weather extends Equatable {
  final String cityName;
  final double temperature;
  final String condition;
  final String description;
  final String iconCode;
  final int timezoneOffset;

  const Weather({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.timezoneOffset,
  });

  @override
  List<Object?> get props => [
        cityName,
        temperature,
        condition,
        description,
        iconCode,
        timezoneOffset,
      ];
}
