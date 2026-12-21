import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:medifind/core/services/api_service.dart';

void main() {
  test('submits coordinates and returns pharmacy data from the API', () async {
    final client = MockClient((request) async {
      expect(request.method, 'POST');
      expect(request.url.path, '/userRequest/create');
      expect(jsonDecode(request.body), {
        'Query': 'Paracetamol',
        'Location': [71.5249, 34.0151],
      });
      return http.Response(
        jsonEncode({
          'pharma': [
            {'name': 'Test pharmacy'},
          ],
        }),
        200,
      );
    });
    final api = ApiService.forTesting(
      client: client,
      apiUrl: 'https://example.test',
    );
    final results = await api.createMedicineRequest(
      medicine: 'Paracetamol',
      longitude: 71.5249,
      latitude: 34.0151,
    );
    expect(results.single['name'], 'Test pharmacy');
    client.close();
  });

  test('reports a failed medicine request to the UI', () async {
    final client = MockClient(
      (_) async => http.Response(
        jsonEncode({
          'success': false,
          'message': 'Request could not be saved.',
        }),
        500,
      ),
    );
    final api = ApiService.forTesting(
      client: client,
      apiUrl: 'https://example.test',
    );
    await expectLater(
      api.createMedicineRequest(
        medicine: 'Paracetamol',
        longitude: 71.5249,
        latitude: 34.0151,
      ),
      throwsA(
        isA<ApiException>().having(
          (error) => error.message,
          'message',
          'Request could not be saved.',
        ),
      ),
    );
    client.close();
  });
}
