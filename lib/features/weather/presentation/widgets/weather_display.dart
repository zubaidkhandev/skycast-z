import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../domain/entities/forecast_day.dart';
import '../../domain/entities/weather.dart';
import 'forecast_list.dart';

import 'package:flutter_animate/flutter_animate.dart';

class WeatherDisplay extends StatelessWidget {
  final Weather weather;
  final List<ForecastDay> forecast;

  const WeatherDisplay({
    super.key,
    required this.weather,
    required this.forecast,
  });

  String _getGreeting() {
    final cityTime = DateTime.now().toUtc().add(
      Duration(seconds: weather.timezoneOffset),
    );
    final hour = cityTime.hour;
    if (hour >= 5 && hour < 12) {
      return "Good Morning  Zubaid☀️";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon 🌤️";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening 🌇";
    } else {
      return "Good Night 🌙";
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          // Greeting Section
          Text(
            _getGreeting(),
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: Colors.white70,
            ),
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 10),
          // City Name Row mapped with Share Option
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                weather.cityName,
                style: GoogleFonts.outfit(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  final String shareText = "🌦️ Weather in ${weather.cityName}\n"
                      "🌡️ Temperature: ${weather.temperature.toStringAsFixed(1)}°C\n"
                      "☁️ Condition: ${weather.condition}\n\n"
                      "Presented by Zubaid Khan";
                  Share.share(shareText);
                },
                icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.greenAccent),
                tooltip: 'Share via WhatsApp',
              ),
            ],
          ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 20),
          // Glassmorphism Weather Card
          Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 40,
                  horizontal: 20,
                ),
                margin: const EdgeInsets.symmetric(horizontal: 30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Image.network(
                          'https://openweathermap.org/img/wn/${weather.iconCode}@4x.png',
                          width: 150,
                          height: 150,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(
                                Icons.wb_sunny_rounded,
                                size: 100,
                                color: Colors.amber,
                              ),
                        )
                        .animate(
                          onPlay: (controller) =>
                              controller.repeat(reverse: true),
                        )
                        .moveY(
                          begin: -5,
                          end: 5,
                          duration: 2.seconds,
                          curve: Curves.easeInOut,
                        ),
                    Text(
                      '${weather.temperature.toStringAsFixed(1)}°C',
                      style: GoogleFonts.outfit(
                        fontSize: 64,
                        fontWeight: FontWeight.w300,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      weather.condition.toUpperCase(),
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 2,
                        color: Colors.white70,
                      ),
                    ),
                    Text(
                      weather.description,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
              )
              .animate()
              .fadeIn(delay: 400.ms, duration: 800.ms)
              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
          const SizedBox(height: 30),
          // Forecast Section
          ForecastList(
            forecast: forecast,
          ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1, end: 0),
          const SizedBox(height: 30),
          // Last Updated Info
          Text(
            'Local Time: ${DateFormat('hh:mm a').format(DateTime.now().toUtc().add(Duration(seconds: weather.timezoneOffset)))}',
            style: GoogleFonts.outfit(fontSize: 14, color: Colors.white38),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
