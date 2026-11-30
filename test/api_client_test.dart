import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';

const _experienceJson = <String, dynamic>{
  'id': 'abc',
  'title': 'RISTEK',
  'role': 'Member',
  'description': 'Marketing',
  'category': 'organization',
  'thumbnail': null,
  'started_at': '2026-03-01T00:00:00Z',
  'ended_at': null,
  'star_count': 2,
  'is_starred': false,
  'starred_by_names': 'a, b',
};

const _educationJson = <String, dynamic>{
  'id': 'abc',
  'institution': 'Universitas Indonesia',
  'degree': 'Sistem Informasi',
  'description': 'Kuliah',
  'thumbnail': null,
  'started_at': '2025-08-01T00:00:00Z',
  'ended_at': null,
  'star_count': 2,
  'is_starred': false,
  'starred_by_names': 'a, b',
};

ApiClient _client(Future<http.Response> Function(http.Request) handler) {
  return ApiClient(client: MockClient(handler), baseUrl: 'http://test');
}

Matcher _throwsStatus(int statusCode) {
  return throwsA(
    isA<ApiException>().having((e) => e.statusCode, 'statusCode', statusCode),
  );
}

void main() {
  group('Experience', () {
    final experience = Experience(
      title: 'RISTEK',
      role: 'Member',
      description: 'Marketing',
      category: 'organization',
      startedAt: DateTime.utc(2026, 3),
    );

    test('getExperiences is public and parses snake_case fields', () async {
      final api = _client((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/api/v1/experiences/');
        expect(request.headers.containsKey('Authorization'), isFalse);
        return http.Response(jsonEncode([_experienceJson]), 200);
      });

      final result = await api.getExperiences();

      expect(result.single.id, 'abc');
      expect(result.single.startedAt, DateTime.utc(2026, 3));
      expect(result.single.starCount, 2);
    });

    test('getExperiences throws ApiException on a server error', () {
      final api = _client((_) async => http.Response('error', 500));

      expect(api.getExperiences(), _throwsStatus(500));
    });

    test('createExperience sends the token and omits server fields', () async {
      final api = _client((request) async {
        expect(request.method, 'POST');
        expect(request.headers['Authorization'], 'Token secret');

        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body['started_at'], '2026-03-01T00:00:00.000Z');
        expect(body.containsKey('id'), isFalse);
        expect(body.containsKey('star_count'), isFalse);
        return http.Response(jsonEncode(_experienceJson), 201);
      });

      final created = await api.createExperience(experience, token: 'secret');

      expect(created.id, 'abc');
    });

    test('createExperience throws ApiException on 401', () {
      final api = _client((_) async => http.Response('invalid token', 401));

      expect(
        api.createExperience(experience, token: 'old'),
        _throwsStatus(401),
      );
    });
  });

  group('Education', () {
    final education = Education(
      institution: 'Universitas Indonesia',
      degree: 'Sistem Informasi',
      description: 'Kuliah',
      startedAt: DateTime.utc(2025, 8),
    );

    test('getEducations is public and parses snake_case fields', () async {
      final api = _client((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/api/v1/educations/');
        expect(request.headers.containsKey('Authorization'), isFalse);
        return http.Response(jsonEncode([_educationJson]), 200);
      });

      final result = await api.getEducations();

      expect(result.single.id, 'abc');
      expect(result.single.startedAt, DateTime.utc(2025, 8));
      expect(result.single.starCount, 2);
    });

    test('getEducations throws ApiException on a server error', () {
      final api = _client((_) async => http.Response('error', 500));

      expect(api.getEducations(), _throwsStatus(500));
    });

    test('createEducation sends the token and omits server fields', () async {
      final api = _client((request) async {
        expect(request.method, 'POST');
        expect(request.headers['Authorization'], 'Token secret');

        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body['started_at'], '2025-08-01T00:00:00.000Z');
        expect(body.containsKey('id'), isFalse);
        expect(body.containsKey('star_count'), isFalse);
        return http.Response(jsonEncode(_educationJson), 201);
      });

      final created = await api.createEducation(education, token: 'secret');

      expect(created.id, 'abc');
    });

    test('createEducation throws ApiException on 401', () {
      final api = _client((_) async => http.Response('invalid token', 401));

      expect(api.createEducation(education, token: 'old'), _throwsStatus(401));
    });
  });

  test('logout clears the session even when the server rejects it', () async {
    final api = _client((_) async => http.Response('invalid token', 401));
    final auth = AuthState(api, initialToken: 'old');

    await auth.logout();

    expect(auth.isLoggedIn, isFalse);
  });
}
