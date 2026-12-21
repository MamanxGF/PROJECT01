import 'package:flutter/material.dart';

import '../data/weather_repository.dart';
import '../models/weather_data.dart';
import '../theme/app_theme.dart';
import '../widgets/weather_metric_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherRepository _repository = WeatherRepository();
  WeatherData? _weather;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  @override
  void dispose() {
    _repository.close();
    super.dispose();
  }

  Future<void> _loadWeather() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await _repository.fetchWeather();
      if (!mounted) return;
      setState(() {
        _weather = result;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final weather = _weather;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: RefreshIndicator(
              onRefresh: _loadWeather,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
                    sliver: SliverList.list(
                      children: [
                        _Header(
                          loading: _loading,
                          onRefresh: _loadWeather,
                        ),
                        const SizedBox(height: 30),
                        const _LocationHeading(),
                        const SizedBox(height: 16),
                        if (_error != null && weather == null)
                          _ErrorPanel(
                            message: _error!,
                            onRetry: _loadWeather,
                          )
                        else ...[
                          if (_error != null)
                            _StaleDataNotice(message: _error!),
                          if (weather == null)
                            const _LoadingWeatherCard()
                          else
                            _CurrentWeatherCard(weather: weather),
                          const SizedBox(height: 22),
                          if (weather == null)
                            const _LoadingMetrics()
                          else
                            _MetricsGrid(weather: weather),
                          const SizedBox(height: 14),
                          _RainAlertCard(weather: weather),
                          const SizedBox(height: 30),
                          _SectionHeading(
                            title: 'Hourly forecast',
                            trailing: 'NEXT 24 HOURS',
                          ),
                          const SizedBox(height: 14),
                          if (weather == null)
                            const _LoadingForecastPanel()
                          else
                            _HourlyForecastPanel(items: _nextHours(weather)),
                          const SizedBox(height: 28),
                          _SectionHeading(
                            title: '7-day forecast',
                            trailing: 'THIS WEEK',
                          ),
                          const SizedBox(height: 14),
                          if (weather == null)
                            const _LoadingForecastPanel()
                          else
                            _DailyForecastPanel(items: weather.daily),
                          const SizedBox(height: 28),
                          const _Attribution(),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<HourlyForecast> _nextHours(WeatherData weather) {
    return _upcomingForecastHours(weather, 24);
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.loading, required this.onRefresh});

  final bool loading;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.cloud_rounded,
            color: AppColors.primary,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PROJECT1',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      letterSpacing: 1.2,
                    ),
              ),
              Text(
                'WEATHER INTELLIGENCE',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 9,
                      letterSpacing: 1.1,
                    ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Refresh weather',
          onPressed: loading ? null : onRefresh,
          icon: loading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh_rounded),
          style: IconButton.styleFrom(
            backgroundColor: AppColors.surface,
            foregroundColor: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _LocationHeading extends StatelessWidget {
  const _LocationHeading();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.location_on_outlined,
          size: 17,
          color: AppColors.primary,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR ACTIVE LOCATION',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      letterSpacing: 0.8,
                    ),
              ),
              const SizedBox(height: 3),
              Text(
                'PT HWASEUNG INDONESIA · JEPARA',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 11,
                    ),
              ),
            ],
          ),
        ),
        Text(
          'LIVE WEATHER',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 10,
                color: AppColors.success,
                letterSpacing: 0.7,
              ),
        ),
      ],
    );
  }
}

class _CurrentWeatherCard extends StatelessWidget {
  const _CurrentWeatherCard({required this.weather});

  final WeatherData weather;

  @override
  Widget build(BuildContext context) {
    final current = weather.current;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF173B5B), Color(0xFF10233B), Color(0xFF111C2E)],
        ),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.22)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -12,
            top: -22,
            child: Icon(
              Icons.cloud_rounded,
              size: 150,
              color: Colors.white.withValues(alpha: 0.045),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CURRENT CONDITIONS',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.primary,
                      letterSpacing: 1.2,
                    ),
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    _weatherIcon(current.weatherCode, current.isDay),
                    size: 58,
                    color: const Color(0xFFD7EFFF),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    '${current.temperature.round()}°',
                    style: const TextStyle(
                      fontSize: 68,
                      height: 0.95,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w300,
                      letterSpacing: -3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                weatherDescription(current.weatherCode),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 5),
              Text(
                'Feels like ${current.apparentTemperature.round()}° · '
                '${_formatTime(current.time)} WIB',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _InfoPill(
                    icon: Icons.water_drop_outlined,
                    label: 'Humidity ${current.humidity.round()}%',
                  ),
                  _InfoPill(
                    icon: Icons.air_rounded,
                    label: 'Wind ${current.windSpeed.round()} km/h',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Updated ${_formatTime(weather.fetchedAt)} · '
                'Forecast by Open-Meteo',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 10,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoadingWeatherCard extends StatelessWidget {
  const _LoadingWeatherCard();

  @override
  Widget build(BuildContext context) {
    return const _LoadingForecastPanel(
      label: 'Connecting to Open-Meteo…',
      height: 190,
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textPrimary,
                ),
          ),
        ],
      ),
    );
  }
}

class _MetricsGrid extends StatelessWidget {
  const _MetricsGrid({required this.weather});

  final WeatherData weather;

  @override
  Widget build(BuildContext context) {
    final current = weather.current;
    final nextHours = _upcomingForecastHours(weather, 6);
    final rainChance = nextHours.isEmpty
        ? 0
        : nextHours
            .map((item) => item.precipitationProbability)
            .fold<double>(0, (a, b) => a > b ? a : b);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 650 ? 4 : 2;
        final cardWidth =
            (constraints.maxWidth - (columns - 1) * 12) / columns;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(
              width: cardWidth,
              child: WeatherMetricCard(
                icon: Icons.water_drop_outlined,
                label: 'Humidity',
                value: current.humidity.round().toString(),
                unit: '%',
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: WeatherMetricCard(
                icon: Icons.air_rounded,
                label: 'Wind speed',
                value: current.windSpeed.round().toString(),
                unit: ' km/h',
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: WeatherMetricCard(
                icon: Icons.umbrella_outlined,
                label: 'Rain chance · 6h',
                value: rainChance.round().toString(),
                unit: '%',
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: WeatherMetricCard(
                icon: Icons.compress_rounded,
                label: 'Pressure',
                value: current.pressure.round().toString(),
                unit: ' hPa',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.trailing});

  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        Text(
          trailing,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontSize: 9,
                letterSpacing: 0.7,
              ),
        ),
      ],
    );
  }
}

class _HourlyForecastPanel extends StatelessWidget {
  const _HourlyForecastPanel({required this.items});

  final List<HourlyForecast> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const _EmptyForecastPanel(label: 'Hourly forecast is unavailable.');
    }
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: SizedBox(
        height: 142,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 20),
          itemBuilder: (context, index) {
            final item = items[index];
            return SizedBox(
              width: 58,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    index == 0 ? 'Now' : _formatTime(item.time),
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  Icon(
                    _weatherIcon(item.weatherCode, true),
                    color: AppColors.primary,
                    size: 25,
                  ),
                  Text(
                    '${item.temperature.round()}°',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    '${item.precipitationProbability.round()}%',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.primary,
                          fontSize: 11,
                        ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DailyForecastPanel extends StatelessWidget {
  const _DailyForecastPanel({required this.items});

  final List<DailyForecast> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const _EmptyForecastPanel(label: 'Daily forecast is unavailable.');
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            _DailyForecastRow(item: items[i], isToday: i == 0),
            if (i != items.length - 1)
              const Divider(height: 1, color: AppColors.border),
          ],
        ],
      ),
    );
  }
}

class _DailyForecastRow extends StatelessWidget {
  const _DailyForecastRow({required this.item, required this.isToday});

  final DailyForecast item;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          SizedBox(
            width: 66,
            child: Text(
              isToday ? 'Today' : _weekday(item.date),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ),
          Icon(
            _weatherIcon(item.weatherCode, true),
            color: AppColors.primary,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '${item.precipitationProbability.round()}% rain',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 11,
                  ),
            ),
          ),
          Text(
            '${item.temperatureMax.round()}°',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(width: 12),
          Text(
            '${item.temperatureMin.round()}°',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _ErrorPanel extends StatelessWidget {
  const _ErrorPanel({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const Icon(Icons.cloud_off_rounded, color: AppColors.secondary, size: 34),
          const SizedBox(height: 12),
          Text('Weather data unavailable',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Try again'),
          ),
        ],
      ),
    );
  }
}

class _StaleDataNotice extends StatelessWidget {
  const _StaleDataNotice({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        'Refresh failed. Showing the last successful data. $message',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

class _LoadingMetrics extends StatelessWidget {
  const _LoadingMetrics();

  @override
  Widget build(BuildContext context) {
    return const _LoadingForecastPanel(label: 'Loading weather details…', height: 90);
  }
}

class _LoadingForecastPanel extends StatelessWidget {
  const _LoadingForecastPanel({
    this.label = 'Loading forecast…',
    this.height = 110,
  });

  final String label;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 12),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _EmptyForecastPanel extends StatelessWidget {
  const _EmptyForecastPanel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
    );
  }
}

class _Attribution extends StatelessWidget {
  const _Attribution();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'WEATHER DATA BY OPEN-METEO · PROJECT1',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.secondary,
          fontSize: 10,
          letterSpacing: 1.1,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

IconData _weatherIcon(int code, bool isDay) {
  if (code == 0) return isDay ? Icons.wb_sunny_rounded : Icons.nightlight_round;
  if (code <= 2) return Icons.cloud_queue_rounded;
  if (code == 3) return Icons.cloud_rounded;
  if (code == 45 || code == 48) return Icons.foggy;
  if (code >= 51 && code <= 67) return Icons.grain_rounded;
  if (code >= 71 && code <= 77) return Icons.ac_unit_rounded;
  if (code >= 80 && code <= 82) return Icons.shower_rounded;
  if (code >= 95) return Icons.thunderstorm_rounded;
  return Icons.cloud_rounded;
}

String _formatTime(DateTime dateTime) {
  final local = dateTime.toLocal();
  return '${local.hour.toString().padLeft(2, '0')}:'
      '${local.minute.toString().padLeft(2, '0')}';
}

String _weekday(DateTime date) {
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return days[date.weekday - 1];
}

class _RainAlertCard extends StatelessWidget {
  const _RainAlertCard({required this.weather});

  final WeatherData? weather;

  @override
  Widget build(BuildContext context) {
    final nextHours =
        weather == null ? <HourlyForecast>[] : _upcomingForecastHours(weather!, 6);
    final chance = nextHours.isEmpty
        ? null
        : nextHours
            .map((item) => item.precipitationProbability)
            .fold<double>(0, (a, b) => a > b ? a : b);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF102A35),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.notifications_active_outlined,
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart Rain Alert',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  chance == null
                      ? 'Rain monitoring will be available when forecast data loads.'
                      : 'Highest rain probability in the next 6 hours: '
                          '${chance.round()}%. Automatic notifications are planned for a later phase.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

List<HourlyForecast> _upcomingForecastHours(WeatherData weather, int count) {
  final now = DateTime.now();
  return weather.hourly
      .where((item) => item.time.toLocal().isAfter(
            now.subtract(const Duration(minutes: 30)),
          ))
      .take(count)
      .toList();
}
