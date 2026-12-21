# PROJECT1 — Weather App

A cloud-first Flutter weather app for Android and Web, with a dark, modern interface and a planned backend-driven rain alert.

## Approved MVP
- Open-Meteo weather data
- Firebase backend (Firestore, Cloud Functions, Cloud Scheduler, FCM)
- One active location: PT Hwaseung Indonesia, Banyuputih, Jepara
- Backend forecast evaluation every 10 minutes
- Rain alert targeted approximately one hour before forecast rain
- 30-day notification history
- Dark mode only; no user-facing account or registration
- Flutter Web preview and Android builds via GitHub Actions

## Implementation status

### Phase 1 — Foundation
- [x] Flutter project foundation
- [x] Material 3 dark design system
- [x] Responsive dashboard shell
- [x] GitHub Actions CI, Web build, and Android APK workflow

### Phase 2 — Open-Meteo integration
- [x] Open-Meteo HTTP client and typed response models
- [x] Current conditions: temperature, feels-like, humidity, wind, pressure
- [x] 24-hour hourly forecast
- [x] 7-day daily forecast
- [x] Loading, retry, refresh, and stale-data error states
- [x] Weather model parsing test
- [ ] Confirm the final factory pin/coordinates against the user's preferred map pin
- [ ] Verify successful CI, Web, and Android build for the integrated version

### Later phases
- [ ] Firebase project configuration
- [ ] Firestore data model and security rules
- [ ] Scheduled forecast evaluation and rain-event detection
- [ ] Firebase Cloud Messaging push notifications
- [ ] Flutter Web deployment to Firebase Hosting

## Location configuration

The app currently uses a provisional coordinate near the PT Hwaseung Indonesia address / Plus Code reference in Banyuputih, Jepara:

- Latitude: `-6.7145`
- Longitude: `110.72675`
- Timezone: `Asia/Jakarta`

The coordinate is an initial map-area estimate, not a surveyed factory-gate coordinate. Confirm the exact map pin before relying on it for operational alerts.

## Open-Meteo integration

The app requests current, hourly, and daily forecast variables from the public Open-Meteo Forecast API. Temperature is shown in Celsius, wind in km/h, and the API timezone is set to Asia/Jakarta. The dashboard includes Open-Meteo attribution.

The Smart Rain Alert card currently shows forecast context only. It does not send notifications or apply a final rain threshold yet; those behaviors belong to the Firebase alert phase.

## Development

Use a cloud development environment such as GitHub Codespaces. Install the Flutter SDK in the cloud environment. Generate the Android and Web platform folders once, then run:

```bash
flutter create --platforms=web,android --project-name project1_weather .
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

The CI workflow generates the platform scaffolding in its temporary build workspace before compiling Web and Android.

## Build artifacts

The GitHub Actions workflow validates the project, builds Flutter Web, and builds a release APK. Web output and the APK are uploaded as workflow artifacts when a run succeeds. Firebase Hosting deployment will be configured after Firebase project setup.

## Product requirements

See [docs/PRD.md](docs/PRD.md).
