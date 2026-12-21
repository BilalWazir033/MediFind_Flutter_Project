# Lab 14 demo and Week 15 checklist

## Run the connected flow

1. Start the team's existing backend using its setup instructions. Use a test
   account and test data.
2. For an Android emulator, run
   `flutter run --dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000`.
   For a phone, replace the address with the reachable host URL. For desktop,
   use the host's local URL. If your working copy includes the Week 13 demo
   switch, also pass `--dart-define=MEDIFIND_USE_API=true` to use the backend.
3. Sign in with a backend test account. Open medicine search, enter a medicine
   and valid coordinates, then tap Request availability. Capture the results
   and the successful submission message from the running app.
4. Capture the loading indicator while a request is pending, or capture the
   validation message after submitting an empty medicine field. To demonstrate
   a backend failure, stop the local backend and submit again, then capture the
   error message. Restore the backend afterward.
5. Run `flutter test test/medicine_request_api_test.dart`. The tests use a
   simulated HTTP response and do not replace the live device demonstration.

## Week 15 checklist

- Confirm the live request and returned pharmacy results on the target device.
- Verify pharmacy inbox and available/unavailable responses against the same
  backend, including an empty inbox and a failed request.
- Confirm registration, OTP verification and sign-in against the test
  environment.
- Review the connected-mode behavior of chat, directory and admin screens.
  Their current demo data is local and needs backend integration where required.
- Collect the final screenshots or recording and rehearse the demo.
