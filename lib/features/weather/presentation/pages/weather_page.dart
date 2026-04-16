import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/weather_bloc.dart';
import '../widgets/weather_display.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0C1E), // Deep dark premium background
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1E1F3D),
              const Color(0xFF0B0C1E),
            ],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<WeatherBloc, WeatherState>(
            builder: (context, state) {
              if (state is WeatherEmpty) {
                return const Center(
                  child: Text(
                    'Search for a city',
                    style: TextStyle(color: Colors.white54),
                  ),
                );
              } else if (state is WeatherLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                );
              } else if (state is WeatherLoaded) {
                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<WeatherBloc>().add(
                          LoadWeather(state.weather.cityName),
                        );
                  },
                  child: WeatherDisplay(
                    weather: state.weather,
                    forecast: state.forecast,
                  ),
                );
              } else if (state is WeatherError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline,
                            color: Colors.redAccent, size: 60),
                        const SizedBox(height: 10),
                        Text(
                          'Error: ${state.message}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        TextButton(
                          onPressed: () {
                            context
                                .read<WeatherBloc>()
                                .add(const LoadWeather('Swabi'));
                          },
                          child: const Text('Try Again'),
                        )
                      ],
                    ),
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
