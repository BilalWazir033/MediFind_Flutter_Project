# MediFind — Lab Task 14: Backend Integration

Course CS-314, Mobile Application Development Lab  
University of Engineering & Technology Peshawar  
Semester 5 · Week 14

## Checkpoint

The selected flow is a user submitting a medicine availability request.
The Flutter client sends the medicine and coordinates to the existing
MediFind Express API. The screen displays the returned nearby pharmacies.
Connected mode requires a running backend and a valid user session.

| Location | Responsibility |
| --- | --- |
| `lib/core/services/api_service.dart` | `createMedicineRequest` sends POST `/userRequest/create` with `Query` and `Location` in longitude, latitude order. |
| `lib/screens/medicines/medicine_search_screen.dart` | The Request availability button invokes `_search`. It validates input, shows progress, disables the button while waiting, displays results and reports errors. |
| `test/medicine_request_api_test.dart` | Tests request encoding, response mapping and a failed response using an HTTP test client. |

See [the demo and Week 15 checklist](LAB14_DEMO.md) for run instructions,
evidence capture and remaining integration work.

## Viva answers

1. The app uses the team's Express REST API for the connected medicine flow.
2. The request is in `ApiService.createMedicineRequest`.
3. Flutter can call `build()` repeatedly. Sending requests from a button
   action avoids duplicate submissions during rebuilds.
4. The screen shows a progress indicator while busy and a message after
   success or an `ApiException`.
5. Week 15 includes the live demo, verification of the pharmacy response
   flow and the remaining connected screens listed above.

## Evidence status

The two medicine API tests passed using simulated HTTP responses.
Flutter detected Windows, Chrome and Edge as available targets.
Live device screenshots and a successful backend run still need to be
captured. No screenshot of sample data is presented as a live result.
