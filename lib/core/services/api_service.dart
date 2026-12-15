import 'dart:convert';

import 'package:http/http.dart' as http;

/// API client for the Node/Express MediFind semester project backend.
///
/// Set the server URL at build time, for example:
/// flutter run --dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000
class ApiService {
  ApiService._();

  static final ApiService instance = ApiService._();

  static const String baseUrl = String.fromEnvironment(
    'MEDIFIND_API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  /// Week 13 runs with sample data. Enable the API explicitly for Week 14 with
  /// --dart-define=MEDIFIND_USE_API=true.
  static const bool useApi =
      bool.fromEnvironment('MEDIFIND_USE_API', defaultValue: false);

  final http.Client _client = http.Client();
  final Map<String, String> _cookies = {};
  Map<String, dynamic>? currentUser;
  final List<Map<String, dynamic>> _demoRequests = [
    {
      '_id': 'demo-1',
      'medicineName': 'Paracetamol 500mg',
      'originalText': 'Paracetamol',
      'userId': {'FullName': 'Ayesha Khan'},
      'status': 'pending',
    },
    {
      '_id': 'demo-2',
      'medicineName': 'Cetirizine 10mg',
      'originalText': 'Cetirizine',
      'userId': {'FullName': 'Hamza Ali'},
      'status': 'pending',
    },
  ];

  bool get isSignedIn => currentUser != null;

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    if (!useApi) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      final pharmacy = email.toLowerCase().contains('pharmacy');
      currentUser = {
        'FullName': pharmacy ? 'Demo Pharmacy' : _displayName(email),
        'Email': email,
        'Role': pharmacy ? 'Pharmacy' : 'User',
      };
      return currentUser!;
    }
    final response = await _send(
      'POST',
      '/login',
      body: {'Email': email, 'Password': password},
    );
    final user = _asMap(response['user']);
    if (user == null) {
      throw const ApiException('The server did not return a user account.');
    }
    currentUser = user;
    return user;
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
    required double longitude,
    required double latitude,
  }) async {
    if (!useApi) return;
    await _send(
      'POST',
      '/signup',
      body: {
        'Role': 'User',
        'FullName': fullName,
        'Email': email,
        'Password': password,
        'PhoneNumber': phoneNumber,
        'location': [longitude, latitude],
      },
    );
  }

  Future<void> verifyOtp(String otp) async {
    if (!useApi) return;
    await _send('POST', '/Verifyemail', body: {'otp': otp});
  }

  Future<List<Map<String, dynamic>>> createMedicineRequest({
    required String medicine,
    required double longitude,
    required double latitude,
  }) async {
    if (!useApi) {
      final normalizedMedicine = _sampleMedicine(medicine);
      _demoRequests.insert(0, {
        '_id': 'demo-${DateTime.now().microsecondsSinceEpoch}',
        'medicineName': normalizedMedicine,
        'originalText': normalizedMedicine,
        'userId': {'FullName': currentUser?['FullName'] ?? 'MediFind user'},
        'status': 'pending',
      });
      return [
        {
          'name': 'City Care Pharmacy',
          'phone': '+92 300 1234567',
          'location': {'coordinates': [longitude, latitude]},
        },
        {
          'name': 'Shifa Medical Store',
          'phone': '+92 333 7654321',
          'location': {'coordinates': [longitude + 0.002, latitude + 0.001]},
        },
      ];
    }
    final response = await _send(
      'POST',
      '/userRequest/create',
      body: {
        'Query': medicine,
        'Location': [longitude, latitude],
      },
    );
    return _asList(response['pharma']);
  }

  Future<List<Map<String, dynamic>>> getPharmacyRequests() async {
    if (!useApi) {
      return _demoRequests
          .where((request) => request['status'] == 'pending')
          .map((request) => Map<String, dynamic>.from(request))
          .toList();
    }
    final response = await _send('GET', '/CheckAvalibility');
    return _asList(response['data']);
  }

  Future<void> updateRequestStatus(String id, String status) async {
    if (status != 'completed' && status != 'rejected') {
      throw const ApiException('Choose a supported request status.');
    }
    if (!useApi) {
      final request = _demoRequests.where((item) => item['_id'] == id);
      if (request.isNotEmpty) request.first['status'] = status;
      return;
    }
    await _send('POST', '/ChangeStatus/$id/$status');
  }

  Future<void> logout() async {
    if (!useApi) {
      currentUser = null;
      _cookies.clear();
      return;
    }
    try {
      await _send('POST', '/logout');
    } catch (_) {
      // Clear the local session even when the server is currently unreachable.
    } finally {
      currentUser = null;
      _cookies.clear();
    }
  }

  static String _displayName(String email) {
    final localPart = email.split('@').first;
    final words = localPart
        .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), ' ')
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty);
    final name = words
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
    return name.isEmpty ? 'MediFind User' : name;
  }

  static String _sampleMedicine(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.contains('para')) return 'Paracetamol 500mg';
    if (normalized.contains('ceti')) return 'Cetirizine 10mg';
    if (normalized.contains('ibu')) return 'Ibuprofen 200mg';
    return query.trim();
  }

  Future<Map<String, dynamic>> _send(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final headers = <String, String>{'Accept': 'application/json'};
    if (_cookies.isNotEmpty) {
      headers['Cookie'] = _cookies.entries
          .map((e) => '${e.key}=${e.value}')
          .join('; ');
    }
    if (body != null) headers['Content-Type'] = 'application/json';

    late http.Response response;
    try {
      switch (method) {
        case 'GET':
          response = await _client
              .get(uri, headers: headers)
              .timeout(const Duration(seconds: 20));
          break;
        case 'POST':
          response = await _client
              .post(
                uri,
                headers: headers,
                body: body == null ? null : jsonEncode(body),
              )
              .timeout(const Duration(seconds: 20));
          break;
        default:
          throw const ApiException('Unsupported request method.');
      }
    } on Exception catch (error) {
      if (error is ApiException) rethrow;
      throw ApiException(
        'Could not reach MediFind server at $baseUrl. Check the server URL and connection.',
      );
    }

    for (final setCookie
        in response.headers['set-cookie']?.split(',') ?? const <String>[]) {
      final pair = setCookie.split(';').first.trim();
      final separator = pair.indexOf('=');
      if (separator > 0) {
        _cookies[pair.substring(0, separator)] = pair.substring(separator + 1);
      }
    }

    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } on FormatException {
      decoded = response.body;
    }
    final payload = _asMap(decoded) ?? <String, dynamic>{};
    final failed =
        response.statusCode < 200 ||
        response.statusCode >= 300 ||
        payload['success'] == false;
    if (failed) {
      final message =
          payload['message']?.toString() ??
          (decoded is String && decoded.isNotEmpty
              ? decoded
              : 'Request failed (${response.statusCode}).');
      throw ApiException(message);
    }
    return payload;
  }

  static Map<String, dynamic>? _asMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) {
      return value.map((key, value) => MapEntry(key.toString(), value));
    }
    return null;
  }

  static List<Map<String, dynamic>> _asList(dynamic value) {
    if (value is! List) return const [];
    return value.map(_asMap).whereType<Map<String, dynamic>>().toList();
  }
}

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

