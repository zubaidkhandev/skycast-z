import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import '../../domain/entities/forecast_day.dart';
import '../../domain/entities/weather.dart';
import '../../domain/usecases/get_forecast.dart';
import '../../domain/usecases/get_weather.dart';
import '../../domain/usecases/get_forecast_by_location.dart';
import '../../domain/usecases/get_weather_by_location.dart';

// --- Events ---
abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object?> get props => [];
}

class LoadWeather extends WeatherEvent {
  final String cityName;

  const LoadWeather(this.cityName);

  @override
  List<Object?> get props => [cityName];
}

class LoadCurrentLocationWeather extends WeatherEvent {}

// --- States ---
abstract class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object?> get props => [];
}

class WeatherEmpty extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherLoaded extends WeatherState {
  final Weather weather;
  final List<ForecastDay> forecast;

  const WeatherLoaded(this.weather, this.forecast);

  @override
  List<Object?> get props => [weather, forecast];
}

class WeatherError extends WeatherState {
  final String message;

  const WeatherError(this.message);

  @override
  List<Object?> get props => [message];
}

// --- Bloc ---
class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeather getWeather;
  final GetForecast getForecast;
  final GetWeatherByLocation getWeatherByLocation;
  final GetForecastByLocation getForecastByLocation;

  WeatherBloc({
    required this.getWeather,
    required this.getForecast,
    required this.getWeatherByLocation,
    required this.getForecastByLocation,
  }) : super(WeatherEmpty()) {
    on<LoadWeather>((event, emit) async {
      emit(WeatherLoading());
      try {
        final weather = await getWeather.execute(event.cityName);
        final forecast = await getForecast.execute(event.cityName);
        emit(WeatherLoaded(weather, forecast));
      } catch (e) {
        emit(WeatherError(e.toString()));
      }
    });

    on<LoadCurrentLocationWeather>((event, emit) async {
      emit(WeatherLoading());
      try {
        bool serviceEnabled;
        LocationPermission permission;

        // Test if location services are enabled.
        serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          // Location services are not enabled don't continue
          // accessing the position and request users of the 
          // App to enable the location services.
          throw Exception('Location services are disabled.');
        }

        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
          if (permission == LocationPermission.denied) {
            // Permissions are denied, fallback to default city
            final weather = await getWeather.execute('Swabi');
            final forecast = await getForecast.execute('Swabi');
            emit(WeatherLoaded(weather, forecast));
            return;
          }
        }
        
        if (permission == LocationPermission.deniedForever) {
          // Permissions are denied forever, fallback to default city
          final weather = await getWeather.execute('Swabi');
          final forecast = await getForecast.execute('Swabi');
          emit(WeatherLoaded(weather, forecast));
          return;
        } 

        // When we reach here, permissions are granted and we can
        // continue accessing the position of the device.
        final position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(accuracy: LocationAccuracy.low));
            
        final weather = await getWeatherByLocation.execute(position.latitude, position.longitude);
        final forecast = await getForecastByLocation.execute(position.latitude, position.longitude);
        
        emit(WeatherLoaded(weather, forecast));
      } catch (e) {
        // Fallback or error
        emit(WeatherError('Failed to get location weather: ${e.toString()}'));
      }
    });
  }
}
