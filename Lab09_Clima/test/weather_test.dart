import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab09_clima/networking.dart';

void main() {
  test(
    'Weather request sends Celsius units and parses real API shape',
    () async {
      final service = WeatherService(
        client: MockClient((request) async {
          expect(request.url.queryParameters['q'], 'Hanoi,VN');
          expect(request.url.queryParameters['units'], 'metric');
          expect(request.url.queryParameters['appid'], 'test-key');
          return http.Response(
            jsonEncode({
              'name': 'Hanoi',
              'main': {'temp': 28.5},
              'weather': [
                {'id': 800, 'description': 'clear sky'},
              ],
            }),
            200,
          );
        }),
      );
      final result = await service.byCity('Hanoi,VN', 'test-key');
      expect(result.temperature, 28.5);
      expect(result.city, 'Hanoi');
      service.dispose();
    },
  );
  test('Rejected key and missing city produce clear errors', () async {
    for (final status in [401, 404, 429, 500]) {
      final service = WeatherService(
        client: MockClient((_) async => http.Response('{}', status)),
      );
      await expectLater(service.byCity('x', 'key'), throwsException);
      service.dispose();
    }
  });
}
