# ATM Fascia Capture App

Flutter mobile app for standardized ATM fascia photography.

Stack: Flutter (iOS + Android), camera, geolocator, image, path_provider, permission_handler. Offline-first; ATMs list is bundled in assets.

Features implemented (v0 scaffold):
- Camera screen with blackout overlay outside dynamic rectangular mask by aspect ratio
- Permissions request for Camera and Location
- Load bundled assets/atms.json and find nearest ATM by geolocation (50m radius)
- Camera capture (flash auto), Review screen with Retake/Save and sharpness analysis
- Timestamp embedding on save
- About page with app version and data file version

Not yet implemented:
- Real-time sharpness and level indicators (currently UI stubs)
- Polished UI, gallery save on both platforms

Getting started:
1) Install Flutter SDK
2) flutter pub get
3) Connect a device or start an emulator/simulator
4) flutter run -d android  or  flutter run -d ios

Project structure:
- lib/screens: camera_screen.dart, review_screen.dart, about_screen.dart
- lib/services: permissions, asset loading, geolocation helper
- lib/utils: sharpness and timestamp helpers
- lib/widgets: mask overlay and indicators
- assets/atms.json: bundled ATM list (sample)

Roadmap (to be created as GitHub issues after repo creation):
- Real-time sharpness (Laplacian variance on preview stream) and bubble level
- Better mask sizing UI + on-screen guidance
- Save to gallery and export flow
- QA hardening and platform permissions polishing

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
