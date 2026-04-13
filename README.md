# QRide

**QRide** is a ride and delivery booking system built as a capstone Flutter application. One app serves **customers** and **business owners**, with Supabase for auth and data and Google Maps for map-first experiences.

**Repository:** [github.com/ShioriiCodes/QRide](https://github.com/ShioriiCodes/QRide)  
**Default branch:** `master`

---

## Overview

QRide lets users book rides and deliveries, browse food and hardware categories, and (for business owners) manage product listings. The UI follows a **blue (#2563EB) and green (#22C55E)** brand with **light and dark** Material 3 themes, Android-first.

---

## Tech stack

| Layer | Technology |
|--------|------------|
| Framework | Flutter (Dart) |
| State | Riverpod |
| Backend | Supabase (Auth, Postgres, Realtime) |
| Maps | Google Maps Flutter |

---

## Features

### Authentication & roles

- Splash routing: first launch, returning session, and login flows  
- Registration with roles: **customer** and **business_owner**  
- Forgot password (Supabase reset email)  
- **Role upgrades** (from Profile): become a business owner (business record + profile role update) or apply as a driver (pending application; driver operations live in a separate Driver app)

### Customer experience

- Map-first home with search, quick actions, and bottom sheet  
- Bookings, chat, and profile tabs  
- Booking flow with trip summary, review sheet, and driver search UI

### Business owner

- Dashboard, product management, listings, and booking history  
- Products scoped by authenticated owner

### Reliability

- Map fallback when the API key is not configured  
- Supabase initialization guards to avoid startup crashes

---

## Project structure (high level)

```
lib/
├── core/           # theme, constants, services (Supabase, launch)
├── data/           # models, repositories, datasources
├── features/       # auth, booking, customer, business_owner, profile, chat
└── shared/         # reusable widgets
supabase/           # SQL schema reference
```

---

## Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) (SDK compatible with `pubspec.yaml`, e.g. Dart ^3.11)  
- Android Studio / Xcode (for device or emulator)  
- A [Supabase](https://supabase.com/) project  
- A [Google Maps](https://developers.google.com/maps) API key (Android: manifest / `strings.xml` as in your project)

---

## Configuration

Secrets should **not** be committed. If keys were ever pushed to a public remote, **rotate** them in Supabase and Google Cloud Console immediately. Prefer build-time defines:

```bash
flutter run --dart-define=SUPABASE_URL=your_url \
  --dart-define=SUPABASE_ANON_KEY=your_anon_key \
  --dart-define=GOOGLE_MAPS_API_KEY=your_maps_key
```

`lib/core/constants/env.dart` reads from `String.fromEnvironment` with **empty defaults** so secrets are not stored in the repo. Pass values via `--dart-define` (or use IDE run configurations) for local runs and CI builds.

Apply the schema in `supabase/schema.sql` to your Supabase project (including `driver_applications` and any migrations you add).

---

## Run the app

```bash
flutter pub get
flutter analyze
flutter run
```

---

## Branching

- **`master`** — main integration branch for this repository.  
- Use feature branches and open pull requests into `master` as your team prefers.

---

## License

Specify your license here (e.g. MIT) if you plan to open-source the project.

---

## Authors

Capstone project — **QRide** team. Update with names and institution as needed.
