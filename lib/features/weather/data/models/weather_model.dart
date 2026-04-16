import '../../domain/entities/weather.dart';

/// Data model for Weather that includes JSON parsing logic.
/// Extends the domain Entity to keep clean separation.
class WeatherModel extends Weather {
  const WeatherModel({
    required super.cityName,
    required super.temperature,
    required super.condition,
    required super.description,
    required super.iconCode,
    required super.timezoneOffset,
  });

  /// Factory constructor to create a model from OpenWeatherMap JSON response.
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      // temperature is in Kelvin in basic OWM, but we will use units=metric in the API call
      temperature: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      iconCode: json['weather'][0]['icon'],
      timezoneOffset: json['timezone'] ?? 0,
    );
  }

  /// Converts the model back to JSON (useful for caching/persistence).
  Map<String, dynamic> toJson() {
    return {
      'name': cityName,
      'main': {'temp': temperature},
      'weather': [
        {'main': condition, 'description': description, 'icon': iconCode},
      ],
      'timezone': timezoneOffset,
    };
  }
}
