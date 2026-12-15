# ElderCare App

A Flutter app that helps elderly people take their medication on time and alerts a family member when a dose is missed.

## Features

- **Accounts:** sign up with email verification, log in, reset a forgotten password (Firebase Authentication)
- **Medications:** add, edit and delete medications with dosage, times per day and a duration of 1–60 days (Cloud Firestore)
- **Alarms:** a sound alarm at every dose time
- **Missed doses:** if an alarm is missed, the app sends an SMS to the emergency contact through Twilio
- **Emergency calls:** call an emergency contact from inside the app
- **Tracking:** medication history and progress screens
- **Profile and settings**

## Tech

Flutter · Dart · Firebase Authentication · Cloud Firestore · Twilio (SMS) · flutter_phone_direct_caller · audioplayers · permission_handler

## Project structure

```text
lib/
├── main.dart
├── firebase_options.dart
├── Screens/      # 17 screens: login, sign-up, home, add/edit medication, alarm, missed alarm, history, progress, emergency calls, ...
└── services/
    └── twilio_service.dart   # emergency SMS through Twilio
```

## Run

The Twilio credentials are not stored in the code. Pass them when you run the app:

```bash
flutter pub get
flutter run \
  --dart-define=TWILIO_ACCOUNT_SID=your_sid \
  --dart-define=TWILIO_AUTH_TOKEN=your_token \
  --dart-define=TWILIO_NUMBER=+1xxxxxxxxxx
```

