import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather_data.dart';

class WeatherRepository {
  WeatherRepository({http.Client? client}) : _client = client ?? http.Client();

  static const latitude = -6.7145;
  static const longitude = 110.72675;

  final http.Client _client;

  Future<WeatherData> fetchWeather() async {
    final uri = Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',
      {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,'
            'is_day,precipitation,weather_code,wind_speed_10m,surface_pressure',
        'hourly': 'temperature_2m,precipitation_probability,precipitation,'
            'weather_code,wind_speed_10m',
        'daily': 'weather_code,temperature_2m_max,temperature_2m_min,'
            'precipitation_probability_max,precipitation_sum',
        'forecast_days': '7',
        'timezone': 'Asia/Jakarta',
        'wind_speed_unit': 'kmh',
      },
    );

    final response = await _client.get(uri).timeout(
          const Duration(seconds: 20),
        );

    if (response.statusCode != 200) {
      throw WeatherApiException(
        'Weather service returned status ${response.statusCode}.',
      );
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const WeatherApiException('Unexpected weather response.');
    }

    try {
      return WeatherData.fromJson(decoded);
    } on FormatException {
      throw const WeatherApiException('Weather data format is invalid.');
    } on TypeError {
      throw const WeatherApiException('Weather data is incomplete.');
    }
  }

  void close() => _client.close();
}

class WeatherApiException implements Exception {
  const WeatherApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
