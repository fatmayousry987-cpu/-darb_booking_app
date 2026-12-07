# Darb Booking

Flutter mobile prototype for Darb intercity bus booking. Front-end only, with data from a local JSON asset.

## Features

- Trip search by origin, destination and date, with validation
- Trip list from `assets/data/trips.json`, showing departure times, prices in EGP and remaining seats
- Seat selection grid (up to 4 seats)
- Passenger details form with client-side validation
- Booking summary with a confirmation animation
- English and Arabic with RTL layout, switchable from the app bar

## Project structure

```
lib/
  models/     trip.dart, route_args.dart
  screens/    search, trips, seats, passenger, summary
  widgets/    trip_card.dart
  utils/      validators.dart
  routes.dart named routes and argument passing
  app_colors.dart
assets/
  data/trips.json
  translations/en.json, ar.json
test/
  trip_test.dart, validators_test.dart
```

## Run

Requirements: Flutter SDK (stable channel), an Android emulator or a device.

```bash
git clone https://github.com/fatmayousry987-cpu/-darb_booking_app
cd darb_booking
flutter pub get
flutter run
```

## Tests

```bash
flutter test
```

## Screens and flow

Search → Trips → Seats (returns the chosen seats) → Passenger details → Summary.
