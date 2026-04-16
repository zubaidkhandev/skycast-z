import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../domain/entities/forecast_day.dart';
import 'forecast_detail_sheet.dart';

class ForecastList extends StatelessWidget {
  final List<ForecastDay> forecast;

  const ForecastList({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            '5-Day Forecast',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(
          height: 180,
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
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: forecast.length,
              itemBuilder: (context, index) {
                final day = forecast[index];
                return ForecastItem(day: day, index: index);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class ForecastItem extends StatelessWidget {
  final ForecastDay day;
  final int index;

  const ForecastItem({super.key, required this.day, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (context) => WeatherDetailSheet(day: day),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 120,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat('E').format(day.date), // Mon, Tue, etc.
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 5),
            Image.network(
              'https://openweathermap.org/img/wn/${day.iconCode}.png',
              width: 50,
              height: 50,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.cloud_queue,
                color: Colors.white38,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '${day.maxTemp.toStringAsFixed(0)}°',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              '${day.minTemp.toStringAsFixed(0)}°',
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: Colors.white54,
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: (100 * index).ms).fadeIn(duration: 500.ms).slideX(begin: 0.2, end: 0);
  }
}
