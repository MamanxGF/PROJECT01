# PROJECT1 — Weather App

A cloud-first Flutter weather app for Android and Web, with a dark, modern interface and a planned backend-driven rain alert.

## Approved MVP
- Open-Meteo weather data
- Firebase backend (Firestore, Cloud Functions, Cloud Scheduler, FCM)
- One active location
- Backend forecast evaluation every 10 minutes
- Rain alert targeted approximately one hour before forecast rain
- 30-day notification history
- Dark mode only; no user-facing account or registration
- Flutter Web preview and Android builds via GitHub Actions

## Phase 1 status
- [x] Flutter project foundation
- [x] Material 3 dark design system
- [x] Responsive dashboard shell
- [x] GitHub Actions CI, Web build, and Android APK workflow configured
- [ ] Successful CI, Web, and Android build verification
- [ ] Firebase project configuration
- [ ] Open-Meteo integration
- [ ] Rain-event detection and push notifications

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
