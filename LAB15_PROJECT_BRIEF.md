# MediFind — CS-314 project brief and demonstration

## Project plan

MediFind helps people request medicine availability from nearby pharmacies. The main users are medicine seekers and pharmacy staff. The mobile client uses Flutter and Dart, with an existing Express and MongoDB backend. Firebase Core is initialized in the Flutter application.

The three core features are medicine availability requests, nearby pharmacy results, and pharmacy responses to requests. The main screens are sign-in, user home, medicine search, pharmacy results, and the pharmacy request dashboard. Results are shown within the search screen.

The client needs a medicine name and search coordinates. The backend supplies matching pharmacy records and request status. Chat and administration are supplementary screens whose connected behavior depends on backend support.

## Team record

Add the actual names, registration numbers and agreed responsibilities before submission. Record instructor approval only if it was received.

## Milestones

| Week | Work |
| --- | --- |
| 10 | Project scope, team record and Firebase connection |
| 11 | Mobile screen designs and classroom API practice |
| 12 | Opening screens, shared styling and navigation |
| 13 | Forms, validation, remaining screens and feedback |
| 14 | Connect the medicine request flow and handle response states |
| 15 | Demonstrate the running app and explain individual contributions |

## Demonstration sequence

1. Explain the medicine availability problem and intended users.
2. Open the app and show the home screen and medicine search.
3. Submit a test medicine and coordinates. Show the returned results or the empty state.
4. Show a pharmacy request and its response if the connected environment is available.
5. Show a required-field validation message and explain loading and error feedback.
6. Explain the Flutter screens, shared styles and service layer. Each member describes their own contribution.

## Recording and attendance

Lab 15 asks for a video and attendance by all members. The instructor message contains missing words about the recording and playback method. Confirm those details with the instructor. Record the actual running app, review the video for readable text and audible narration, and keep a local playback copy. Avoid displaying personal credentials.

## Evidence checklist

- Lab 10: Firebase console and running app screenshots, or the actual setup blocker.
- Lab 11: mobile design file `PROJECT_DESIGN.html`; record actual classroom practice evidence separately.
- Lab 12: capture two implemented screens and record actual member contributions.
- Lab 13: capture navigation and a validation message, and retain the backend requirements list in `LAB14_SUBMISSION.md`.
- Lab 14: capture a successful connected operation and a loading or error state.
- Lab 15: record the demonstration and check playback on the presentation computer.

These captures and approvals require actual evidence. No screenshots or attendance records are implied by this checklist.
