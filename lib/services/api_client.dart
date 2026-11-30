import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/config.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/models/experience.dart';

/// Exception thrown when an API request returns a non-2xx status code.
class ApiException implements Exception {
  const ApiException(this.statusCode, this.message);

  final int statusCode;
  final String message;

  @override
  String toString() => 'ApiException($statusCode): $message';
}

/// HTTP client for the MyPortfolio Django REST Framework backend.
class ApiClient {
  ApiClient({
    http.Client? client,
    this.baseUrl = apiBaseUrl,
    this.timeout = const Duration(seconds: 20),
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl;
  final Duration timeout;

  static const String _experiencesPath = '/api/v1/experiences/';
  static const String _educationsPath = '/api/v1/educations/';

  Uri _uri(String path) => Uri.parse('$baseUrl$path');

  Map<String, String> _headers({String? token}) => {
    'Accept': 'application/json',
    'Content-Type': 'application/json; charset=UTF-8',
    if (token != null) 'Authorization': 'Token $token',
  };

  /// Public: no token is needed to read experiences.
  Future<List<Experience>> getExperiences() async {
    final response = await _client
        .get(_uri(_experiencesPath), headers: _headers())
        .timeout(timeout);
    _ensureSuccess(response);

    final decoded = _decode(response) as List<dynamic>;
    return decoded
        .map((item) => Experience.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Authenticated: the backend only lets the portfolio owner create.
  Future<Experience> createExperience(
    Experience experience, {
    required String token,
  }) async {
    final response = await _client
        .post(
          _uri(_experiencesPath),
          headers: _headers(token: token),
          body: jsonEncode(experience.toJson()),
        )
        .timeout(timeout);
    _ensureSuccess(response);

    return Experience.fromJson(_decode(response) as Map<String, dynamic>);
  }

  /// Public: no token is needed to read educations.
  Future<List<Education>> getEducations() async {
    final response = await _client
        .get(_uri(_educationsPath), headers: _headers())
        .timeout(timeout);
    _ensureSuccess(response);

    final decoded = _decode(response) as List<dynamic>;
    return decoded
        .map((item) => Education.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Authenticated: the backend only lets the portfolio owner create.
  Future<Education> createEducation(
    Education education, {
    required String token,
  }) async {
    final response = await _client
        .post(
          _uri(_educationsPath),
          headers: _headers(token: token),
          body: jsonEncode(education.toJson()),
        )
        .timeout(timeout);
    _ensureSuccess(response);

    return Education.fromJson(_decode(response) as Map<String, dynamic>);
  }

  Future<String> obtainToken(String username, String password) async {
    final response = await _client
        .post(
          _uri('/api/v1/auth/token/'),
          headers: _headers(),
          body: jsonEncode({'username': username, 'password': password}),
        )
        .timeout(timeout);
    _ensureSuccess(response);

    final decoded = _decode(response) as Map<String, dynamic>;
    return decoded['token'] as String;
  }

  Future<void> logout({required String token}) async {
    final response = await _client
        .post(_uri('/api/v1/auth/logout/'), headers: _headers(token: token))
        .timeout(timeout);
    _ensureSuccess(response);
  }

  Object? _decode(http.Response response) =>
      jsonDecode(utf8.decode(response.bodyBytes));

  void _ensureSuccess(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return;
    }
    throw ApiException(response.statusCode, response.body);
  }
}
