# MediFind — Flutter Semester Project

**Course:** CS-314 Mobile Application Development Lab

**Project domain:** Mobile application development
**Mobile implementation:** Flutter and Dart
**Existing system:** AI Medical Availability System (React frontend + Express/MongoDB backend)
**Student contribution recorded in this repository:** Bilal — Flutter adaptation, mobile screens, API integration, and project documentation.

## 1. Problem statement

People may need to call several pharmacies to find out whether a medicine is in stock. MediFind provides a mobile workflow to submit a medicine request with a search location and return nearby pharmacies that are approved and online. Pharmacy users can review nearby requests and record whether they can provide the medicine.

## 2. Objectives

1. Build a cross platform mobile client using Dart and Flutter.
2. Connect the client to the existing Express backend rather than treating sample records as live inventory.
3. Support email verified accounts and role aware user and pharmacy screens.
4. Send medicine requests with geographic coordinates and display the backend's pharmacy results.
5. Provide a pharmacy request queue with available and unavailable responses.

## 3. Users and modules

### User

- Register with name, email, phone, password, and search coordinates.
- Verify the email using the OTP sent by the backend.
- Sign in to a user account.
- Search a medicine and submit the request to the backend.
- Review participating pharmacies returned near the selected coordinates.

### Pharmacy

- Sign in to an existing pharmacy account.
- Load pending requests within the backend's 10 km radius.
- Mark each request available or unavailable.

### Shared mobile app

- Splash and sign in screens.
- Account registration and OTP verification.
- User home and medicine search screens.
- Pharmacy request dashboard.
- Shared colors, theme, navigation, field validation, and network error handling.

## 4. System architecture

```text
Flutter app (Dart)
  ├── Screens: auth, home, medicine search, pharmacy dashboard
  └── ApiService: JSON requests + in-memory session/JWT cookies
           │ HTTP
           ▼
Express API (Node.js)
  ├── Authentication and email OTP
  ├── Medicine request and pharmacy routes
  └── Mongoose models and geographic queries
           │
           ▼
       MongoDB
```

The Flutter client sends coordinates as `[longitude, latitude]`, matching GeoJSON and the backend's MongoDB geospatial queries. The backend creates a request and searches for approved, online pharmacies within 10 km. Pharmacy accounts query nearby pending requests and update their status.

## 5. API integration

| Screen/action | Request | Backend behavior |
| --- | --- | --- |
| Register | `POST /signup` | Creates account and sends email OTP |
| Verify | `POST /Verifyemail` | Verifies OTP using the signup session |
| Sign in | `POST /login` | Checks credentials and returns user plus auth cookies |
| Search | `POST /userRequest/create` | Creates request and returns matching pharmacies |
| Pharmacy inbox | `GET /CheckAvalibility` | Returns nearby pending requests for pharmacy role |
| Pharmacy response | `POST /ChangeStatus/:id/:status` | Updates request status to completed or rejected |
| Sign out | `POST /logout` | Clears server and app session state |

## 6. Data used

The Flutter client does not embed a fake pharmacy catalogue as live search results. Search results come from the backend. The request model records the user's original search text, normalized medicine name, location, status, and pharmacy responses. Pharmacy records contain a name, phone number, geographic point, approval state, and online state.

## 7. Setup and demonstration

1. Configure the backend environment and start the Node server following the backend repository's instructions.
2. Start the Flutter app against the backend URL. Android emulator example:

   ```bash
   flutter pub get
   flutter run --dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000
   ```

3. Register a test user with a valid email and phone number. Use the backend's delivered OTP to verify the account.
4. Sign in, search a medicine, and submit coordinates in longitude/latitude order.
5. Sign in as an approved pharmacy account on a second session/device, open the pharmacy requests screen, and respond to a request.
6. Capture genuine screenshots from the running app for the course submission and put them in `screenshots/`.

For a physical Android device, use the development computer's LAN address rather than `10.0.2.2`. A reachable backend, MongoDB, and email configuration are required for account and API flows.

## 8. Scope and limitations

- The app uses manually entered map coordinates. Device GPS and map-based location selection are not implemented.
- New pharmacy registration with license upload is not implemented in Flutter; use an already provisioned pharmacy account for the dashboard demonstration.
- User request history is not shown because the existing backend does not expose a user request history endpoint.
- Real time chat, payments/subscriptions, admin approval, and image uploads remain features of the separate web/backend project and are not implemented in this semester's Flutter client.
- Search results reflect backend pharmacy participation and online status. Users should confirm medicine, strength, and price with a pharmacy before visiting.
- Cookies are kept in memory and require the user to sign in again after restarting the app.
- The backend must be reachable over the configured HTTP URL. The project enables Android cleartext traffic for local development; production should use HTTPS.

## 9. Viva prompts

1. **Why Flutter and Dart?** Flutter builds a consistent cross platform interface from a shared Dart codebase.
2. **How does the app talk to the backend?** `ApiService` sends JSON over HTTP and keeps response cookies for authenticated requests.
3. **Why send longitude before latitude?** The backend stores coordinates as GeoJSON, whose order is `[longitude, latitude]`.
4. **How are nearby pharmacies found?** The Express backend runs a MongoDB `$near` query with a 10 km maximum distance and filters approved, online pharmacies.
5. **What happens after a medicine search?** The app sends a request; the backend stores it and returns matching pharmacy records.
6. **Why is the OTP session cookie retained?** The backend associates the verification request with the email stored in the signup session.
7. **What would be a next improvement?** Add device location with permission handling, persistent secure cookie storage, and a user request history endpoint.

## 10. Contributions

- **Bilal:** Flutter app adaptation, API client, user authentication screens, medicine request flow, pharmacy dashboard, and semester documentation.
- **Other contributors:** Add each person's actual contribution before submission. The Flutter repository does not contain a confirmed contribution breakdown for the other team members.
