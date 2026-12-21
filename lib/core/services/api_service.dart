import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/user_roles.dart';

/// API client for the Node/Express MediFind semester project backend.
///
/// Set the server URL at build time, for example:
/// flutter run --dart-define=MEDIFIND_API_BASE_URL=http://10.0.2.2:3000
class ApiService {
  ApiService._({http.Client? client, String? apiUrl, bool? connected})
    : _client = client ?? http.Client(),
      _apiUrl = apiUrl ?? baseUrl,
      _connected = connected ?? useApi;

  /// Creates a client for testing the same API operations with a supplied HTTP client.
  factory ApiService.forTesting({
    required http.Client client,
    required String apiUrl,
  }) => ApiService._(client: client, apiUrl: apiUrl, connected: true);

  static final ApiService instance = ApiService._();

  static const String baseUrl = String.fromEnvironment(
    'MEDIFIND_API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  /// Week 13 runs with sample data. Enable the API explicitly for Week 14 with
  /// --dart-define=MEDIFIND_USE_API=true.
  static const bool useApi = bool.fromEnvironment(
    'MEDIFIND_USE_API',
    defaultValue: false,
  );

  final http.Client _client;
  final String _apiUrl;
  final bool _connected;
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
  final List<Map<String, dynamic>> _demoAccounts = [
    {
      'FullName': 'Ayesha Khan',
      'Email': 'user@medifind.demo',
      'Role': UserRoles.user,
      'Active': true,
    },
    {
      'FullName': 'City Care Pharmacy Owner',
      'Email': 'pharmacy@medifind.demo',
      'Role': UserRoles.pharmacy,
      'PharmacyName': 'City Care Pharmacy',
      'Active': true,
    },
    {
      'FullName': 'MediFind Administrator',
      'Email': 'admin@medifind.demo',
      'Role': UserRoles.admin,
      'Active': true,
    },
  ];
  final List<Map<String, dynamic>> _demoPharmacies = [
    {
      'name': 'City Care Pharmacy',
      'ownerEmail': 'pharmacy@medifind.demo',
      'phone': '+92 300 1234567',
      'approved': true,
      'online': true,
    },
    {
      'name': 'Shifa Medical Store',
      'ownerEmail': 'shifa@medifind.demo',
      'phone': '+92 333 7654321',
      'approved': true,
      'online': true,
    },
  ];
  final List<Map<String, dynamic>> _demoConversations = [];

  bool get isSignedIn => currentUser != null;

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    if (!_connected) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      final normalizedEmail = email.trim().toLowerCase();
      final saved = _demoAccounts.where(
        (account) =>
            account['Email']?.toString().toLowerCase() == normalizedEmail,
      );
      if (saved.isNotEmpty && saved.first['Active'] == false) {
        throw const ApiException(
          'This demo account has been disabled by the admin.',
        );
      }
      final inferredRole = normalizedEmail.contains('admin')
          ? UserRoles.admin
          : normalizedEmail.contains('pharmacy')
          ? UserRoles.pharmacy
          : UserRoles.user;
      currentUser = saved.isNotEmpty
          ? Map<String, dynamic>.from(saved.first)
          : {
              'FullName': _displayName(email),
              'Email': email,
              'Role': inferredRole,
              if (inferredRole == UserRoles.pharmacy)
                'PharmacyName': 'City Care Pharmacy',
              'Active': true,
            };
      if (saved.isEmpty) {
        _demoAccounts.add(Map<String, dynamic>.from(currentUser!));
      }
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
    required String role,
    String pharmacyName = '',
  }) async {
    if (!_connected) {
      final account = <String, dynamic>{
        'FullName': fullName,
        'Email': email.trim(),
        'Role': UserRoles.normalize(role),
        'PhoneNumber': phoneNumber,
        'Location': [longitude, latitude],
        'Active': true,
        if (UserRoles.normalize(role) == UserRoles.pharmacy)
          'PharmacyName': pharmacyName.trim(),
      };
      _demoAccounts.removeWhere(
        (saved) =>
            saved['Email']?.toString().toLowerCase() ==
            email.trim().toLowerCase(),
      );
      _demoAccounts.add(account);
      if (UserRoles.normalize(role) == UserRoles.pharmacy &&
          pharmacyName.trim().isNotEmpty) {
        _demoPharmacies.removeWhere(
          (pharmacy) => pharmacy['ownerEmail'] == email.trim(),
        );
        _demoPharmacies.add({
          'name': pharmacyName.trim(),
          'ownerEmail': email.trim(),
          'phone': phoneNumber,
          'approved': true,
          'online': true,
        });
      }
      currentUser = Map<String, dynamic>.from(account);
      return;
    }
    await _send(
      'POST',
      '/signup',
      body: {
        'Role': UserRoles.normalize(role),
        'FullName': fullName,
        'Email': email,
        'Password': password,
        'PhoneNumber': phoneNumber,
        'location': [longitude, latitude],
      },
    );
  }

  Future<void> verifyOtp(String otp) async {
    if (!_connected) return;
    await _send('POST', '/Verifyemail', body: {'otp': otp});
  }

  Future<List<Map<String, dynamic>>> createMedicineRequest({
    required String medicine,
    required double longitude,
    required double latitude,
  }) async {
    if (!_connected) {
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
          'location': {
            'coordinates': [longitude, latitude],
          },
        },
        {
          'name': 'Shifa Medical Store',
          'phone': '+92 333 7654321',
          'location': {
            'coordinates': [longitude + 0.002, latitude + 0.001],
          },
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
    if (!_connected) {
      return _demoRequests
          .where((request) => request['status'] == 'pending')
          .map((request) => Map<String, dynamic>.from(request))
          .toList();
    }
    final response = await _send('GET', '/CheckAvalibility');
    return _asList(response['data']);
  }

  List<Map<String, dynamic>> getPharmacyRequestsSync({
    bool includeClosed = false,
  }) {
    final requests = _connected ? <Map<String, dynamic>>[] : _demoRequests;
    return requests
        .where((request) => includeClosed || request['status'] == 'pending')
        .map((request) => Map<String, dynamic>.from(request))
        .toList();
  }

  void updateRequestStatusSync(String id, String status) {
    if (!['pending', 'completed', 'rejected'].contains(status)) return;
    final matches = _demoRequests.where((request) => request['_id'] == id);
    if (matches.isNotEmpty) matches.first['status'] = status;
  }

  List<Map<String, dynamic>> getDemoAccounts() => _demoAccounts
      .map((account) => Map<String, dynamic>.from(account))
      .toList();

  List<Map<String, dynamic>> getDemoPharmacies() => _demoPharmacies
      .map((pharmacy) => Map<String, dynamic>.from(pharmacy))
      .toList();

  List<Map<String, dynamic>> getDemoConversations() {
    final role = UserRoles.normalize(currentUser?['Role']?.toString());
    if (role == UserRoles.admin) {
      return _demoConversations
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }
    if (role == UserRoles.pharmacy) {
      final pharmacyName =
          currentUser?['PharmacyName']?.toString() ?? 'City Care Pharmacy';
      return _demoConversations
          .where((item) => item['pharmacyName'] == pharmacyName)
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }
    final email = currentUser?['Email']?.toString();
    return _demoConversations
        .where((item) => item['userEmail'] == email)
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  String startDemoConversation({
    required String pharmacyName,
    required String medicine,
  }) {
    final email = currentUser?['Email']?.toString() ?? 'user@medifind.demo';
    final existing = _demoConversations.where(
      (item) =>
          item['userEmail'] == email &&
          item['pharmacyName'] == pharmacyName &&
          item['medicine'] == medicine,
    );
    if (existing.isNotEmpty) return existing.first['id'].toString();
    final id = 'chat-${DateTime.now().microsecondsSinceEpoch}';
    _demoConversations.insert(0, {
      'id': id,
      'userName': currentUser?['FullName'] ?? 'MediFind user',
      'userEmail': email,
      'pharmacyName': pharmacyName,
      'medicine': medicine,
      'messages': <Map<String, dynamic>>[
        {
          'senderRole': UserRoles.user,
          'senderName': currentUser?['FullName'] ?? 'MediFind user',
          'text': 'Hello, do you have $medicine available?',
          'sentAt': DateTime.now().toIso8601String(),
        },
      ],
    });
    return id;
  }

  Map<String, dynamic>? getDemoConversation(String id) {
    final matches = _demoConversations.where((item) => item['id'] == id);
    return matches.isEmpty ? null : Map<String, dynamic>.from(matches.first);
  }

  void sendDemoMessage({required String conversationId, required String text}) {
    final matches = _demoConversations.where(
      (item) => item['id'] == conversationId,
    );
    if (matches.isEmpty || text.trim().isEmpty) return;
    final role = UserRoles.normalize(currentUser?['Role']?.toString());
    final messages = matches.first['messages'] as List<Map<String, dynamic>>;
    messages.add({
      'senderRole': role,
      'senderName': currentUser?['FullName'] ?? 'MediFind user',
      'text': text.trim(),
      'sentAt': DateTime.now().toIso8601String(),
    });
  }

  void setDemoAccountActive(String email, bool active) {
    final matches = _demoAccounts.where(
      (account) =>
          account['Email']?.toString().toLowerCase() == email.toLowerCase(),
    );
    if (matches.isNotEmpty) matches.first['Active'] = active;
  }

  void setDemoAccountRole(String email, String role) {
    final matches = _demoAccounts.where(
      (account) =>
          account['Email']?.toString().toLowerCase() == email.toLowerCase(),
    );
    if (matches.isNotEmpty) matches.first['Role'] = UserRoles.normalize(role);
  }

  void setDemoPharmacyApproval(String name, bool approved) {
    final matches = _demoPharmacies.where(
      (pharmacy) => pharmacy['name'] == name,
    );
    if (matches.isNotEmpty) matches.first['approved'] = approved;
  }

  Future<void> updateRequestStatus(String id, String status) async {
    if (status != 'completed' && status != 'rejected') {
      throw const ApiException('Choose a supported request status.');
    }
    if (!_connected) {
      final request = _demoRequests.where((item) => item['_id'] == id);
      if (request.isNotEmpty) request.first['status'] = status;
      return;
    }
    await _send('POST', '/ChangeStatus/$id/$status');
  }

  Future<void> logout() async {
    if (!_connected) {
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
