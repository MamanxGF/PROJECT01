import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/weather_metric_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                  sliver: SliverList.list(
                    children: [
                      _Header(),
                      const SizedBox(height: 32),
                      _LocationHeading(),
                      const SizedBox(height: 24),
                      _CurrentWeather(),
                      const SizedBox(height: 28),
                      _RainAlertCard(),
                      const SizedBox(height: 30),
                      _SectionHeading(
                        title: 'Weather details',
                        trailing: 'LIVE DATA · COMING SOON',
                      ),
                      const SizedBox(height: 14),
                      const _MetricsGrid(),
                      const SizedBox(height: 30),
                      _SectionHeading(
                        title: 'Hourly forecast',
                        trailing: 'NEXT 24 HOURS',
                      ),
                      const SizedBox(height: 14),
                      const _ComingSoonPanel(
                        icon: Icons.schedule_rounded,
                        title: 'Hourly forecast',
                        subtitle: 'Hourly conditions will appear here once weather data is connected.',
                      ),
                      const SizedBox(height: 24),
                      _SectionHeading(
                        title: '7-day forecast',
                        trailing: 'THIS WEEK',
                      ),
                      const SizedBox(height: 14),
                      const _ComingSoonPanel(
                        icon: Icons.calendar_month_rounded,
                        title: 'Your week, at a glance',
                        subtitle: 'Daily highs, lows, and rain probability are coming in the next phase.',
                      ),
                      const SizedBox(height: 28),
                      const Center(
                        child: Text(
                          'PROJECT1  •  WEATHER, WITH AHEAD-OF-TIME VIEW',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 10,
                            letterSpacing: 1.1,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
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
        Column(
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
        const Spacer(),
        IconButton(
          tooltip: 'Settings (coming soon)',
          onPressed: () {},
          icon: const Icon(Icons.tune_rounded),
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
        Text(
          'YOUR ACTIVE LOCATION',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                letterSpacing: 1.1,
              ),
        ),
        const Spacer(),
        Text(
          'Location setup · Phase 2',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11),
        ),
      ],
    );
  }
}

class _CurrentWeather extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
                'YOUR WEATHER, AT A GLANCE',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.primary,
                      letterSpacing: 1.2,
                    ),
              ),
              const SizedBox(height: 24),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.cloud_queue_rounded,
                    size: 54,
                    color: Color(0xFFD7EFFF),
                  ),
                  SizedBox(width: 14),
                  Text(
                    '--°',
                    style: TextStyle(
                      fontSize: 68,
                      height: 0.95,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w300,
                      letterSpacing: -3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                'Weather data is not connected yet',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Your live conditions will show here after the Open-Meteo integration.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _InfoPill(icon: Icons.thermostat, label: 'Feels like --°'),
                  _InfoPill(icon: Icons.water_drop_outlined, label: 'Rain --%'),
                ],
              ),
            ],
          ),
        ],
      ),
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

class _RainAlertCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
                  'We’ll give you a heads-up before forecast rain.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded,
              size: 14, color: AppColors.success),
        ],
      ),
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

class _MetricsGrid extends StatelessWidget {
  const _MetricsGrid();

  @override
  Widget build(BuildContext context) {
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
              child: const WeatherMetricCard(
                icon: Icons.water_drop_outlined,
                label: 'Humidity',
                value: '--',
                unit: '%',
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: const WeatherMetricCard(
                icon: Icons.air_rounded,
                label: 'Wind speed',
                value: '--',
                unit: ' km/h',
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: const WeatherMetricCard(
                icon: Icons.umbrella_outlined,
                label: 'Rain chance',
                value: '--',
                unit: '%',
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: const WeatherMetricCard(
                icon: Icons.compress_rounded,
                label: 'Pressure',
                value: '--',
                unit: ' hPa',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ComingSoonPanel extends StatelessWidget {
  const _ComingSoonPanel({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 26),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          const Icon(Icons.lock_clock_rounded,
              size: 17, color: AppColors.secondary),
        ],
      ),
    );
  }
}
