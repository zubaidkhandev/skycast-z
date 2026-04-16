import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'features/weather/data/datasources/weather_remote_data_source.dart';
import 'features/weather/data/repositories/weather_repository_impl.dart';
import 'features/weather/domain/repositories/weather_repository.dart';
import 'features/weather/domain/usecases/get_forecast.dart';
import 'features/weather/domain/usecases/get_weather.dart';
import 'features/weather/domain/usecases/get_forecast_by_location.dart';
import 'features/weather/domain/usecases/get_weather_by_location.dart';
import 'features/weather/presentation/bloc/weather_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // --- Features ---
  
  // Bloc
  sl.registerFactory(() => WeatherBloc(
        getWeather: sl(),
        getForecast: sl(),
        getWeatherByLocation: sl(),
        getForecastByLocation: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetWeather(sl()));
  sl.registerLazySingleton(() => GetForecast(sl()));
  sl.registerLazySingleton(() => GetWeatherByLocation(sl()));
  sl.registerLazySingleton(() => GetForecastByLocation(sl()));

  // Repository
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(client: sl()),
  );

  // --- External ---
  sl.registerLazySingleton(() => http.Client());
}
