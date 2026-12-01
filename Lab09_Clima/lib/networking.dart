import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'weather_model.dart';

class WeatherService {
  WeatherService({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;
  Future<Weather> byCity(String city, String key) => _fetch({'q': city}, key);
  Future<Weather> byPosition(double lat, double lon, String key) =>
      _fetch({'lat': '$lat', 'lon': '$lon'}, key);
  Future<Weather> _fetch(Map<String, String> query, String key) async {
    if (key.trim().isEmpty) throw Exception('Hãy nhập API key OpenWeatherMap.');
    try {
      final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
        ...query,
        'appid': key.trim(),
        'units': 'metric',
        'lang': 'vi',
      });
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 20));
      if (response.statusCode == 401) {
        throw Exception('API key chưa hợp lệ hoặc chưa được kích hoạt.');
      }
      if (response.statusCode == 404) {
        throw Exception(
          'Không tìm thấy thành phố. Thử tên kèm mã quốc gia, ví dụ Hanoi,VN.',
        );
      }
      if (response.statusCode == 429) {
        throw Exception('Đã vượt giới hạn yêu cầu. Hãy thử lại sau.');
      }
      if (response.statusCode != 200) {
        throw Exception('Dịch vụ thời tiết đang lỗi (${response.statusCode}).');
      }
      return Weather.fromJson(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
      );
    } on TimeoutException {
      throw Exception('Kết nối quá lâu. Hãy thử lại.');
    } on http.ClientException {
      throw Exception('Không kết nối được. Hãy kiểm tra Internet.');
    }
  }

  void dispose() => _client.close();
}
