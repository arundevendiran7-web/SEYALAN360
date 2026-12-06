# SEYALAN 360 – Flutter Android starter

Tamil-first local services and agriculture marketplace prototype.

## Current prototype
- Tamil home screen and category navigation
- Vehicle rental, drivers, agriculture shops, crop prices, local trades, mechanics categories
- Booking and account placeholder screens
- Responsive Material 3 Android UI

## Important
This is a UI starter/demo, not a production marketplace yet. It does not currently save user accounts, provider listings, prices, or bookings to a server. Before public launch, add Firebase/Supabase authentication, database rules, phone verification, provider moderation, booking persistence, privacy policy, terms, and admin dashboard.

## Build
Use Flutter 3.24+:
```bash
flutter pub get
flutter build apk --release
```

## GitHub Actions
Push the project files to the repository root. The workflow at `.github/workflows/build-apk.yml` builds a release APK in GitHub Actions.
