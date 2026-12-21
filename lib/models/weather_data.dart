class WeatherData {
  const WeatherData({
    required this.timezone,
    required this.current,
    required this.hourly,
    required this.daily,
    required this.fetchedAt,
  });

  final String timezone;
  final CurrentWeather current;
  final List<HourlyForecast> hourly;
  final List<DailyForecast> daily;
  final DateTime fetchedAt;

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final currentJson = json['current'] as Map<String, dynamic>;
    final hourlyJson = json['hourly'] as Map<String, dynamic>;
    final dailyJson = json['daily'] as Map<String, dynamic>;

    final hourlyTimes = (hourlyJson['time'] as List<dynamic>).cast<String>();
    final hourly = <HourlyForecast>[];
    for (var i = 0; i < hourlyTimes.length; i++) {
      hourly.add(HourlyForecast(
        time: DateTime.parse(hourlyTimes[i]),
        temperature: _numberAt(hourlyJson, 'temperature_2m', i),
        precipitationProbability:
            _numberAt(hourlyJson, 'precipitation_probability', i),
        precipitation: _numberAt(hourlyJson, 'precipitation', i),
        weatherCode: _intAt(hourlyJson, 'weather_code', i),
        windSpeed: _numberAt(hourlyJson, 'wind_speed_10m', i),
      ));
    }

    final dailyTimes = (dailyJson['time'] as List<dynamic>).cast<String>();
    final daily = <DailyForecast>[];
    for (var i = 0; i < dailyTimes.length; i++) {
      daily.add(DailyForecast(
        date: DateTime.parse(dailyTimes[i]),
        weatherCode: _intAt(dailyJson, 'weather_code', i),
        temperatureMax: _numberAt(dailyJson, 'temperature_2m_max', i),
        temperatureMin: _numberAt(dailyJson, 'temperature_2m_min', i),
        precipitationProbability:
            _numberAt(dailyJson, 'precipitation_probability_max', i),
        precipitationSum: _numberAt(dailyJson, 'precipitation_sum', i),
      ));
    }

    return WeatherData(
      timezone: json['timezone'] as String? ?? 'Asia/Jakarta',
      current: CurrentWeather(
        time: DateTime.parse(currentJson['time'] as String),
        temperature: _number(currentJson['temperature_2m']),
        apparentTemperature: _number(currentJson['apparent_temperature']),
        humidity: _number(currentJson['relative_humidity_2m']),
        precipitation: _number(currentJson['precipitation']),
        weatherCode: _int(currentJson['weather_code']),
        windSpeed: _number(currentJson['wind_speed_10m']),
        pressure: _number(currentJson['surface_pressure']),
        isDay: _int(currentJson['is_day']) == 1,
      ),
      hourly: hourly,
      daily: daily,
      fetchedAt: DateTime.now(),
    );
  }
}

class CurrentWeather {
  const CurrentWeather({
    required this.time,
    required this.temperature,
    required this.apparentTemperature,
    required this.humidity,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed,
    required this.pressure,
    required this.isDay,
  });

  final DateTime time;
  final double temperature;
  final double apparentTemperature;
  final double humidity;
  final double precipitation;
  final int weatherCode;
  final double windSpeed;
  final double pressure;
  final bool isDay;
}

class HourlyForecast {
  const HourlyForecast({
    required this.time,
    required this.temperature,
    required this.precipitationProbability,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed,
  });

  final DateTime time;
  final double temperature;
  final double precipitationProbability;
  final double precipitation;
  final int weatherCode;
  final double windSpeed;
}

class DailyForecast {
  const DailyForecast({
    required this.date,
    required this.weatherCode,
    required this.temperatureMax,
    required this.temperatureMin,
    required this.precipitationProbability,
    required this.precipitationSum,
  });

  final DateTime date;
  final int weatherCode;
  final double temperatureMax;
  final double temperatureMin;
  final double precipitationProbability;
  final double precipitationSum;
}

double _number(dynamic value) => (value as num?)?.toDouble() ?? 0;

int _int(dynamic value) => (value as num?)?.toInt() ?? 0;

double _numberAt(Map<String, dynamic> json, String key, int index) {
  final values = json[key] as List<dynamic>?;
  if (values == null || index >= values.length) return 0;
  return _number(values[index]);
}

int _intAt(Map<String, dynamic> json, String key, int index) {
  final values = json[key] as List<dynamic>?;
  if (values == null || index >= values.length) return 0;
  return _int(values[index]);
}

String weatherDescription(int code) {
  if (code == 0) return 'Clear sky';
  if (code == 1) return 'Mainly clear';
  if (code == 2) return 'Partly cloudy';
  if (code == 3) return 'Overcast';
  if (code == 45 || code == 48) return 'Fog';
  if (code >= 51 && code <= 57) return 'Drizzle';
  if (code >= 61 && code <= 67) return 'Rain';
  if (code >= 71 && code <= 77) return 'Snow';
  if (code >= 80 && code <= 82) return 'Rain showers';
  if (code == 85 || code == 86) return 'Snow showers';
  if (code >= 95) return 'Thunderstorm';
  return 'Variable conditions';
}
