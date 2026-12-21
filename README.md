# MediFind Flutter Semester Project

MediFind is a mobile medicine availability application adapted from the team's web based **AI Medical Availability System**. Users can register, verify their email, search for a medicine around a map coordinate, and see nearby approved pharmacies that are online. Pharmacy accounts can review local user requests and mark a request available or unavailable.

## Project goals

- Help users locate nearby pharmacies for a requested medicine.
- Let pharmacies respond to medicine availability requests.
- Demonstrate a native cross platform mobile client written in Dart and Flutter.
- Reuse the team's existing Express, MongoDB, and JWT backend through its HTTP API.

## Flutter features

- Account creation with email OTP verification and sign in.
- User and pharmacy role routing after sign in.
- Medicine search with longitude and latitude input.
- API submitted availability requests and nearby pharmacy results.
- Pharmacy inbox for requests within the backend's 10 km search radius.
- Pharmacy response actions for available and unavailable.
- Green Material 3 theme, validation, loading states, empty states, and error messages.

## Technology

- **Mobile:** Flutter, Dart, Material 3
- **Networking:** Dart `http` client with the backend's session and JWT cookies
- **Backend:** Node.js, Express, MongoDB/Mongoose, JWT, Socket.IO
- **Existing web client:** React, Vite, Redux Toolkit

## Firebase setup

The Flutter app initializes Firebase Core with the existing `medifind-96228`
project configuration. Android, iOS, macOS, web, and Windows app IDs are
defined in `lib/firebase_options.dart`; Android also uses
`android/app/google-services.json`. Firebase is initialized at startup and is
ready for Firebase services to be added. Account creation and sign-in continue
to use the existing Express API, not Firebase Authentication. Linux is not
registered as a Firebase app in this project.

The Flutter app does not implement the web project's subscription payments, real time chat, admin console, or pharmacy license file upload. Those features require additional mobile screens and API or file upload work. The current app covers the core user-to-pharmacy availability workflow.

## Configure the backend URL

The default development URL is `http://10.0.2.2:3000`, which reaches a backend running on the host computer from the Android emulator. Override it for another emulator, device, or deployed backend:

```bash
flutter run --dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000
```

For a physical Android device, use the computer's LAN address, for example:

```bash
flutter run --dart-define=MEDIFIND_API_BASE_URL=http://192.168.1.10:3000
```

The backend must be running and reachable from the device. The current backend README documents an HTTP deployment at `http://65.0.89.63`; use HTTPS for a production deployment. Android cleartext HTTP is enabled in this development project so local HTTP endpoints can be tested; remove that setting when using HTTPS in production.

## Run the app

Install Flutter and Android Studio, open this folder, then run:

```bash
flutter pub get
flutter run --dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000
```

To run on Chrome or desktop, use the API URL reachable from that target. For a physical device, replace the emulator URL with the computer's LAN address.

## Backend setup

The API source and deployment instructions are maintained in [Medical_Avalibilty_Syatem_FullStack](https://github.com/BilalWazir033/Medical_Avalibilty_Syatem_FullStack). The web client is in [Medical_Avalibilty_System_FullStack_Frontend](https://github.com/BilalWazir033/Medical_Avalibilty_System_FullStack_Frontend).

The backend requires environment values for MongoDB, JWT, email OTP, and its external integrations. Keep real `.env` files and credentials out of source control. The browser client uses cookies; the Flutter app stores the backend's returned cookies in memory for the current app session.

## Main API calls used by Flutter

| App action | Backend route | Method |
| --- | --- | --- |
| Register | `/signup` | POST |
| Verify email OTP | `/Verifyemail` | POST |
| Sign in | `/login` | POST |
| Submit medicine request | `/userRequest/create` | POST |
| Load pharmacy requests | `/CheckAvalibility` | GET |
| Respond to request | `/ChangeStatus/:id/:status` | POST |
| Sign out | `/logout` | POST |

## Project layout

```text
lib/
  core/
    constants/       Shared app colors
    routes/          Named navigation routes
    services/        Express API client and cookie session
    theme/           Material 3 theme
  screens/
    auth/            Sign in, registration, OTP verification
    home/            User home screen
    medicines/       Medicine request and pharmacy results
    pharmacy/        Pharmacy request dashboard
    splash/          App entry screen
```

## Semester project notes

`LAB12_SUBMISSION.md` contains the objective, module list, API and data flow, implementation scope, backend setup requirements, limitations, a demonstration checklist, and viva prompts. Use the report alongside the source code; do not describe unimplemented payments, chat, geolocation, or admin functionality as part of the Flutter build.
