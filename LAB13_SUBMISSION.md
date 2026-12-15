# MediFind - Lab Task 13 Submission Notes

## Week 13 UI flow

The app opens on the splash screen, then sign-in. In the default demo mode, enter
any non-empty email and password. An email containing `pharmacy` opens the
pharmacy request dashboard; other emails open the user home screen. For example:

- User: `bilal@example.com` / any non-empty password
- Pharmacy: `pharmacy@medifind.demo` / any non-empty password

From the user home screen, open Find medicines, enter a medicine, and submit the
request. The app displays two sample nearby pharmacies and adds the medicine to
the sample pharmacy request inbox. From the pharmacy dashboard, mark a request
available or unavailable. Sign out returns to sign-in. Registration, OTP,
medicine search, and coordinate fields reject missing or invalid input with a
message. The demo is local to the running app and does not store account or
request data between launches.

## Week 14 backend requirements

| Screen/action | Backend work needed in Week 14 |
| --- | --- |
| Sign in and sign out | `POST /login`, retain the authenticated session, and `POST /logout` |
| User registration | `POST /signup`; create the user account and send an OTP |
| OTP verification | `POST /Verifyemail` using the signup session |
| Medicine request | `POST /userRequest/create` with medicine text and `[longitude, latitude]`; return nearby approved, online pharmacies |
| Pharmacy inbox | `GET /CheckAvalibility` for pending requests near the pharmacy |
| Pharmacy response | `POST /ChangeStatus/:id/:status` for available or unavailable responses |

The Week 13 demo does not require a database or a running API. To opt in to the
existing API integration later, run Flutter with
`--dart-define=MEDIFIND_USE_API=true` and provide the server URL using
`--dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000` for an Android
emulator.

## Items to include in the submission package

1. The complete Flutter project source folder (including `lib/` and
   `pubspec.yaml`).
2. Screenshots or a short screen recording showing splash/sign-in, user home,
   medicine request results, pharmacy inbox/status action, and sign-out.
3. A screenshot showing one validation message, such as submitting the medicine
   request with the medicine field empty.
4. This file as the Week 14 backend-requirements list.

Capture the screenshots or recording from the app running on your own emulator
or phone; no screenshots are included in this source package yet.

