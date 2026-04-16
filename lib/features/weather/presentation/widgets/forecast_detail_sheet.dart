import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../domain/entities/forecast_day.dart';
import '../../domain/entities/forecast_hourly.dart';

class WeatherDetailSheet extends StatelessWidget {
  final ForecastDay day;

  const WeatherDetailSheet({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1F3D).withOpacity(0.9),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Modal Handle
                Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 30),

                // Date & Condition
                Column(
                  children: [
                    Text(
                      DateFormat('EEEE, d MMMM').format(day.date),
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      day.description.toUpperCase(),
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        color: Colors.white70,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0),

                const SizedBox(height: 40),

                // Main Info Row
                Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildInfoColumn(
                          'High',
                          '${day.maxTemp.toStringAsFixed(1)}°C',
                          Icons.arrow_upward,
                          Colors.orangeAccent,
                        ),
                        Image.network(
                              'https://openweathermap.org/img/wn/${day.iconCode}@4x.png',
                              width: 100,
                              height: 100,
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
                        _buildInfoColumn(
                          'Low',
                          '${day.minTemp.toStringAsFixed(1)}°C',
                          Icons.arrow_downward,
                          Colors.blueAccent,
                        ),
                      ],
                    )
                    .animate()
                    .fadeIn(delay: 200.ms)
                    .scale(begin: const Offset(0.9, 0.9)),

                const SizedBox(height: 40),

                // Details Grid
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildDetailItem(
                        Icons.water_drop_outlined,
                        'Humidity',
                        '${day.humidity}%',
                      ),
                      _buildDetailItem(
                        Icons.air,
                        'Wind',
                        '${day.windSpeed} m/s',
                      ),
                      _buildDetailItem(
                        Icons.speed,
                        'Pressure',
                        '${day.pressure} hPa',
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0),

                const SizedBox(height: 30),

                // Hourly Forecast Section
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Hourly Forecast',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ).animate().fadeIn(delay: 600.ms),
                const SizedBox(height: 15),
                SizedBox(
                  height: 110,
                  child: ScrollConfiguration(
                    behavior: ScrollConfiguration.of(context).copyWith(
                      dragDevices: {
                        PointerDeviceKind.touch,
                        PointerDeviceKind.mouse,
                      },
                    ),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: day.hourlyForecast.length,
                      itemBuilder: (context, index) {
                        final hourly = day.hourlyForecast[index];
                        return Container(
                              width: 70,
                              margin: const EdgeInsets.only(right: 15),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    DateFormat('ha').format(hourly.time),
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: Colors.white70,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Image.network(
                                    'https://openweathermap.org/img/wn/${hourly.iconCode}.png',
                                    width: 30,
                                    height: 30,
                                  ),
                                  Text(
                                    '${hourly.temp.toStringAsFixed(0)}°',
                                    style: GoogleFonts.outfit(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  if (hourly.pop > 0)
                                    Text(
                                      '${(hourly.pop * 100).toStringAsFixed(0)}%',
                                      style: GoogleFonts.outfit(
                                        fontSize: 10,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                ],
                              ),
                            )
                            .animate(delay: (600 + (index * 50)).ms)
                            .fadeIn()
                            .slideX(begin: 0.2, end: 0);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(
    String label,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(height: 5),
        Text(
          label,
          style: GoogleFonts.outfit(color: Colors.white54, fontSize: 14),
        ),
        Text(
          value,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.outfit(color: Colors.white38, fontSize: 12),
        ),
        Text(
          value,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
