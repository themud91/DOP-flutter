# The Deck of Pain (Flutter)

Native Android version of The Deck of Pain, a card based workout app. Each card drawn from a shuffled deck is an exercise: the suit picks the exercise, the rank sets the number of reps. The goal is to get through the whole deck as fast as possible.

A web version written in vanilla JavaScript is also available: [live demo](https://themud91.github.io/deck-of-pain91/), [source](https://github.com/themud91/deck-of-pain91).

## Features

- 54 card deck (52 cards plus 2 jokers), shuffled with Fisher-Yates.
- Reps per card: Ace 11, J Q K 10, other cards their face value.
- One customizable exercise per suit (default: Spades Burpees, Clubs Squats, Hearts Push-ups, Diamonds Abs).
- Jokers trigger a customizable penalty (default: Plank 1 min).
- Timer with pause, previous and next card, card counter.
- Workout history with date and duration, best time highlighted as a record.
- All settings and history saved locally on the device, works fully offline.

## Download

Get the APK from the [Releases](../../releases) page and install it on an Android phone (arm64). Android will ask you to allow installation from unknown sources.

## Tech stack

- Flutter and Dart
- `shared_preferences` for local storage (settings and history as JSON)
- `flutter_svg` for suit icons (Bootstrap Icons, MIT, embedded as SVG paths)
- Fonts: Orbitron and Share Tech Mono (SIL Open Font License)

## Project structure

```
lib/
  main.dart                 entry point
  app.dart                  MaterialApp and theme
  theme.dart                colors and text styles
  models/                   Suit, PlayingCard, deck creation, Workout
  services/
    training_session.dart   workout state (ChangeNotifier): deck, position, stopwatch, pause
    storage.dart            exercises per suit and joker penalty
    history_storage.dart    workout history and record detection
  screens/                  home screen, history screen
  widgets/                  card view, config form, status bar, buttons, suit icon
test/                       unit and widget tests
```

The UI and the logic are separated: `TrainingSession` holds the workout state and notifies the screens, the storage services wrap `shared_preferences` and fall back to defaults if storage is unavailable.

## Build from source

```
flutter pub get
flutter test
flutter run
```

Release APK (requires your own `android/key.properties` and keystore, both ignored by git):

```
flutter build apk --release --split-per-abi
```

## Author

Guillermo Perez, [GitHub](https://github.com/themud91), [LinkedIn](https://www.linkedin.com/in/guillermo-perez-1739a73a7)
