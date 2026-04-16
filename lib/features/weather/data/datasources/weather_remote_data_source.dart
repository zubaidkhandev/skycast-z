import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/forecast_model.dart';
import '../models/weather_model.dart';
import '../../domain/entities/forecast_day.dart';

/// Interface for fetching weather data from a remote API.
abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getWeather(String cityName);
  Future<List<ForecastDay>> getForecast(String cityName);
  Future<WeatherModel> getWeatherByLocation(double lat, double lon);
  Future<List<ForecastDay>> getForecastByLocation(double lat, double lon);
}

/// Concrete implementation of the remote data source using http.
class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final http.Client client;
  final String apiKey = "75948c755b67d39744db74bcb4df3bce";
  final String baseUrl = "https://api.openweathermap.org/data/2.5";

  WeatherRemoteDataSourceImpl({required this.client});

  @override
  Future<WeatherModel> getWeather(String cityName) async {
    final response = await client.get(
      Uri.parse('$baseUrl/weather?q=$cityName&appid=$apiKey&units=metric'),
    );

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather: ${response.reasonPhrase}');
    }
  }

  @override
  Future<List<ForecastDay>> getForecast(String cityName) async {
    final response = await client.get(
      Uri.parse('$baseUrl/forecast?q=$cityName&appid=$apiKey&units=metric'),
    );

    if (response.statusCode == 200) {
      return ForecastModel.fromJsonList(json.decode(response.body));
    } else {
      throw Exception('Failed to load forecast: ${response.reasonPhrase}');
    }
  }

  @override
  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    final response = await client.get(
      Uri.parse('$baseUrl/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric'),
    );

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather: ${response.reasonPhrase}');
    }
  }

  @override
  Future<List<ForecastDay>> getForecastByLocation(double lat, double lon) async {
    final response = await client.get(
      Uri.parse('$baseUrl/forecast?lat=$lat&lon=$lon&appid=$apiKey&units=metric'),
    );

    if (response.statusCode == 200) {
      return ForecastModel.fromJsonList(json.decode(response.body));
    } else {
      throw Exception('Failed to load forecast: ${response.reasonPhrase}');
    }
  }
}
