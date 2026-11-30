# Ampaw 🎄

Pumili ng ampaw, tuklasin ang pamasko! A Filipino Christmas game for Android, built with Flutter.

## How it plays

1. The host enters the total cash for the round (e.g. ₱500) and how many ampaw to hang (2–50).
2. Players take turns tapping an ampaw.
3. Each ampaw hides either cash or a fun Pinoy-Christmas surprise (yakap, kantahan, mano po, Noche Buena priority, and more).
4. Cash prizes are whole bills only: ₱20, ₱50, ₱100, ₱200, ₱500 or ₱1000. WALANG BUTAL.
5. The cash total never goes over the budget and is less than ₱20 short of it (for example, ₱503 gives ₱500 in cash).
6. About 70% of ampaw can hold cash; the rest are surprises. The maximum budget depends on the number of ampaw (12 ampaw allows up to ₱8000).

## Run it

```bash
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
| `lib/prize.dart` | Prize model, bill denominations, and `generatePrizes()` |
| `lib/setup_screen.dart` | Budget input and ampaw-count slider |
| `lib/play_screen.dart` | Ampaw grid, reveal dialog, running total, reshuffle |
| `lib/ampaw_tile.dart` | Single ampaw tile (closed and opened states) |
| `test/prize_test.dart` | Verifies bills-only prizes and budget totals |
| `test/widget_test.dart` | Smoke test for the setup and play screens |

## Branches

- `main`: stable
- `develop`: ongoing work

Edit the `_surprisePool` list in `prize.dart` to add your own family surprises.