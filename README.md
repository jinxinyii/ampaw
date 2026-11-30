# Ampaw 🎄

Pumili ng ampaw, tuklasin ang pamasko! A Filipino Christmas game for Android.

## How it plays

1. The host enters the total cash for the round (e.g. ₱500) and how many ampaw to hang (6–24).
2. Players take turns tapping an ampaw.
3. Each ampaw hides either cash or a fun Pinoy-Christmas surprise (yakap, kantahan, mano po, Noche Buena priority, and more).
4. All cash prizes add up to exactly the budget (rounded down to the nearest ₱5), so the host never overspends. Each cash prize is at least ₱10, with a few bigger jackpots.

## Run it

This folder contains the Dart source only. Generate the Android platform files once, then run:

```bash
cd ampaw
flutter create . --platforms=android --org com.example --project-name ampaw
flutter pub get
flutter test
flutter run
```

Build an APK to share:

```bash
flutter build apk --release
# build/app/outputs/flutter-apk/app-release.apk
```

## Structure

| File | Purpose |
|---|---|
| `lib/prize.dart` | Prize model and `generatePrizes()` (budget-exact cash split plus surprises) |
| `lib/setup_screen.dart` | Budget and ampaw-count input |
| `lib/play_screen.dart` | Ampaw grid, reveal dialog, running total, reshuffle |
| `lib/ampaw_tile.dart` | Single ampaw tile (closed and opened states) |
| `test/prize_test.dart` | Verifies cash always sums to the budget |

Edit the `_surprisePool` list in `prize.dart` to add your own family surprises.
