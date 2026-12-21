import 'package:flutter_test/flutter_test.dart';
import 'package:project1_weather/models/weather_data.dart';

void main() {
  test('parses current, hourly, and daily Open-Meteo data', () {
    final data = WeatherData.fromJson({
      'timezone': 'Asia/Jakarta',
      'current': {
        'time': '2026-12-21T10:00',
        'temperature_2m': 31.2,
        'relative_humidity_2m': 72,
        'apparent_temperature': 36.1,
        'is_day': 1,
        'precipitation': 0.0,
        'weather_code': 2,
        'wind_speed_10m': 8.5,
        'surface_pressure': 1008.4,
      },
      'hourly': {
        'time': ['2026-12-21T10:00', '2026-12-21T11:00'],
        'temperature_2m': [31.2, 32.0],
        'precipitation_probability': [10, 35],
        'precipitation': [0.0, 0.2],
        'weather_code': [2, 61],
        'wind_speed_10m': [8.5, 9.0],
      },
      'daily': {
        'time': ['2026-12-21', '2026-12-22'],
        'weather_code': [2, 61],
        'temperature_2m_max': [32.0, 30.0],
        'temperature_2m_min': [24.0, 23.0],
        'precipitation_probability_max': [35, 80],
        'precipitation_sum': [0.2, 8.4],
      },
    });

    expect(data.current.temperature, 31.2);
    expect(data.current.humidity, 72);
    expect(data.current.isDay, isTrue);
    expect(data.hourly, hasLength(2));
    expect(data.hourly[1].precipitationProbability, 35);
    expect(data.daily, hasLength(2));
    expect(data.daily[1].precipitationSum, 8.4);
    expect(weatherDescription(61), 'Rain');
  });
}
