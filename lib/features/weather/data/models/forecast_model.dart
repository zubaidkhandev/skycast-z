import '../../domain/entities/forecast_day.dart';
import '../../domain/entities/forecast_hourly.dart';

class ForecastModel extends ForecastDay {
  const ForecastModel({
    required super.date,
    required super.maxTemp,
    required super.minTemp,
    required super.condition,
    required super.description,
    required super.humidity,
    required super.windSpeed,
    required super.pressure,
    required super.iconCode,
    required super.hourlyForecast,
  });

  /// Factory to process the list of 40 forecast segments (every 3 hours)
  /// and reduce them to daily summaries and hourly breakdowns.
  static List<ForecastDay> fromJsonList(Map<String, dynamic> json) {
    final List list = json['list'];
    
    // 1. Create a continuous list of 1-hour interpolated forecasts
    final List<ForecastHourly> allHourly = [];
    for (int i = 0; i < list.length; i++) {
      var item = list[i];
      final time = DateTime.parse(item['dt_txt']);
      final temp = (item['main']['temp'] as num).toDouble();
      final condition = item['weather'][0]['main'];
      final iconCode = item['weather'][0]['icon'];
      final pop = (item['pop'] as num).toDouble();

      allHourly.add(ForecastHourly(
        time: time,
        temp: temp,
        condition: condition,
        iconCode: iconCode,
        pop: pop,
      ));

      if (i < list.length - 1) {
        var nextItem = list[i + 1];
        final nextTime = DateTime.parse(nextItem['dt_txt']);
        final nextTemp = (nextItem['main']['temp'] as num).toDouble();
        final nextPop = (nextItem['pop'] as num).toDouble();
        final String nextCondition = nextItem['weather'][0]['main'];
        final String nextIconCode = nextItem['weather'][0]['icon'];

        int diffHours = nextTime.difference(time).inHours;
        for (int h = 1; h < diffHours; h++) {
          double fraction = h / diffHours;
          allHourly.add(ForecastHourly(
            time: time.add(Duration(hours: h)),
            temp: temp + (nextTemp - temp) * fraction,
            condition: fraction < 0.5 ? condition : nextCondition,
            iconCode: fraction < 0.5 ? iconCode : nextIconCode,
            pop: pop + (nextPop - pop) * fraction,
          ));
        }
      }
    }

    // 2. Group original segments by day for daily summaries
    final Map<String, List<Map<String, dynamic>>> groupedByDay = {};
    for (var item in list) {
      final dateStr = item['dt_txt'].split(' ')[0]; // YYYY-MM-DD
      if (!groupedByDay.containsKey(dateStr)) {
        groupedByDay[dateStr] = [];
      }
      groupedByDay[dateStr]!.add(item);
    }

    final List<ForecastDay> dailyForecasts = [];

    // 3. Process each day
    groupedByDay.forEach((dateKey, segments) {
      if (dailyForecasts.length >= 5) return; // Limit to 5 days as per API

      double maxTemp = -100.0;
      double minTemp = 100.0;
      String? condition;
      String? description;
      int? humidity;
      double? windSpeed;
      int? pressure;
      String? iconCode;

      for (var segment in segments) {
        final temp = (segment['main']['temp'] as num).toDouble();
        if (temp > maxTemp) maxTemp = temp;
        if (temp < minTemp) minTemp = temp;

        // Take the daily condition summary from mid-day (approx 12pm) or first segment
        if (segment['dt_txt'].contains('12:00:00') || condition == null) {
          condition = segment['weather'][0]['main'];
          description = segment['weather'][0]['description'];
          humidity = (segment['main']['humidity'] as num).toInt();
          windSpeed = (segment['wind']['speed'] as num).toDouble();
          pressure = (segment['main']['pressure'] as num).toInt();
          iconCode = segment['weather'][0]['icon'];
        }
      }

      // 4. Extract hourly breakdown for THIS day from allHourly
      final dayHourly = allHourly.where((hourly) {
        final hourlyDateStr = hourly.time.toIso8601String().split('T')[0];
        return hourlyDateStr == dateKey;
      }).toList();

      dailyForecasts.add(ForecastDay(
        date: DateTime.parse(dateKey),
        maxTemp: maxTemp,
        minTemp: minTemp,
        condition: condition ?? 'Unknown',
        description: description ?? '',
        humidity: humidity ?? 0,
        windSpeed: windSpeed ?? 0.0,
        pressure: pressure ?? 0,
        iconCode: iconCode ?? '',
        hourlyForecast: dayHourly,
      ));
    });

    return dailyForecasts;
  }
}
