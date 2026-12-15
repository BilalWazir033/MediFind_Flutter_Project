# MediFind - Lab Task 13 Submission Notes

## Week 13 UI flow

The app opens on the splash screen, then sign-in. The demo roles are distinct:

- User: `user@medifind.demo` / any non-empty password
- Pharmacy Owner: `pharmacy@medifind.demo` / any non-empty password
- Admin: `admin@medifind.demo` / any non-empty password

When creating a profile, choose User, Pharmacy Owner, or Admin. Pharmacy Owners
also enter a pharmacy name. The selected role opens its matching dashboard after
demo verification. The Pharmacy tab on the User home opens the sample pharmacy
directory; the Chats tab opens the user's conversations. Pharmacy Owners get a
request inbox and a chat inbox. Admins can manage demo account roles and access,
approve pharmacies, update medicine requests, and review chats.

From the User home, search a medicine and submit the request. The app displays
sample pharmacies and adds the medicine to the Pharmacy Owner inbox. Tap Chat on
a pharmacy result to ask about that medicine. Messages appear in both the User
and matching Pharmacy Owner inboxes. Admin can review the conversation. The demo
OTP is `123456`. Sign out returns to sign-in. Required fields and coordinates
show validation feedback. Demo accounts, requests, and chats are local to the
running app and reset when it restarts.

## Week 14 backend requirements

| Screen/action | Backend work needed in Week 14 |
| --- | --- |
| Sign in and sign out | `POST /login`, retain the authenticated session, and `POST /logout` |
| User registration | `POST /signup`; create the user account and send an OTP |
| OTP verification | `POST /Verifyemail` using the signup session |
| Medicine request | `POST /userRequest/create` with medicine text and `[longitude, latitude]`; return nearby approved, online pharmacies |
| Pharmacy inbox | `GET /CheckAvalibility` for pending requests near the pharmacy |
| Pharmacy response | `POST /ChangeStatus/:id/:status` for available or unavailable responses |
| Role-based profile | Store `User`, `Pharmacy`, or `Admin` role and pharmacy-owner details; enforce permissions on the server |
| Admin tools | Authorized endpoints to list/update/disable accounts, approve pharmacies, and manage requests |
| Medicine chat | Authenticated conversation list, message history, and send-message endpoints scoped to the user and pharmacy |

The Week 13 demo does not require a database or a running API. To opt in to the
existing API integration later, run Flutter with
`--dart-define=MEDIFIND_USE_API=true` and provide the server URL using
`--dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000` for an Android
emulator.

## Items to include in the submission package

1. The complete Flutter project source folder (including `lib/` and
   `pubspec.yaml`).
2. Screenshots or a short screen recording showing role selection, each role's
   dashboard, medicine results, a User-to-Pharmacy chat exchange, an Admin action,
   and sign-out.
3. A screenshot showing one validation message, such as submitting the medicine
   request with the medicine field empty.
4. This file as the Week 14 backend-requirements list.

Capture the screenshots or recording from the app running on your own emulator
or phone; no screenshots are included in this source package yet.

