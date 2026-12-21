import 'dart:convert';

import 'package:http/http.dart' as http;

/// API client for the Node/Express MediFind semester project backend.
///
/// Set the server URL at build time, for example:
/// flutter run --dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000
class ApiService {
  ApiService._({http.Client? client, String? apiUrl})
    : _client = client ?? http.Client(),
      _apiUrl = apiUrl ?? baseUrl;

  /// Creates a client for testing API operations with a supplied HTTP client.
  factory ApiService.forTesting({
    required http.Client client,
    required String apiUrl,
  }) => ApiService._(client: client, apiUrl: apiUrl);

  static final ApiService instance = ApiService._();

  static const String baseUrl = String.fromEnvironment(
    'MEDIFIND_API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  final http.Client _client;
  final String _apiUrl;
  final Map<String, String> _cookies = {};
  Map<String, dynamic>? currentUser;

  bool get isSignedIn => currentUser != null;

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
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
    await _send('POST', '/Verifyemail', body: {'otp': otp});
  }

  Future<List<Map<String, dynamic>>> createMedicineRequest({
    required String medicine,
    required double longitude,
    required double latitude,
  }) async {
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
    final response = await _send('GET', '/CheckAvalibility');
    return _asList(response['data']);
  }

  Future<void> updateRequestStatus(String id, String status) async {
    if (status != 'completed' && status != 'rejected') {
      throw const ApiException('Choose a supported request status.');
    }
    await _send('POST', '/ChangeStatus/$id/$status');
  }

  Future<void> logout() async {
    try {
      await _send('POST', '/logout');
    } catch (_) {
      // Clear the local session even when the server is currently unreachable.
    } finally {
      currentUser = null;
      _cookies.clear();
    }
  }

  Future<Map<String, dynamic>> _send(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('$_apiUrl$path');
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
        'Could not reach MediFind server at $_apiUrl. Check the server URL and connection.',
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
