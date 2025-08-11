import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mumbai_heritage_walk/core/exceptions/app_exceptions.dart';

class ApiClient {
  static const String _baseUrl = 'https://api.izi.travel';
  static const Map<String, String> _headers = {
    'Accept': 'application/izi-api-v1.x+json',
    'X-IZI-API-KEY': '6c77824f-059f-4562-8b66-c5c316a960db'
  };

  final Duration timeout;

  ApiClient({
    this.timeout = const Duration(seconds: 15),
  });

  Uri _uri(String path) => Uri.parse(_baseUrl + path);

  Future<dynamic> get(String path) async {
    final response = await http
        .get(
          _uri(path),
          headers: _headers,
        )
        .timeout(timeout);
    return _processResponse(response);
  }

  Future<dynamic> post(String path, {Map<String, dynamic>? body}) async {
    final response = await http
        .post(_uri(path),
            headers: {'Content-Type': 'application/json'},
            body: body == null ? null : jsonEncode(body))
        .timeout(timeout);
    return _processResponse(response);
  }

  dynamic _processResponse(http.Response response) {
    final code = response.statusCode;
    if (code >= 200 && code < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    } else {
      throw AppException('Network error: ${response.statusCode}');
    }
  }
}
