
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/air_quality.dart';

class AqicnService {
  final String token;

  AqicnService({required this.token});

  
  Future<AirQuality> fetchByCity(String city) async {
    final url = Uri.parse('https://api.waqi.info/feed/$city/?token=$token');
    final resp = await http.get(url).timeout(const Duration(seconds: 15));
    if (resp.statusCode != 200) {
      throw Exception('Network error: ${resp.statusCode}');
    }

    final Map<String, dynamic> body = json.decode(resp.body) as Map<String, dynamic>;
    
    final status = body['status']?.toString() ?? '';
    if (status != 'ok') {
      final message = body['data'] ?? 'API returned status: $status';
      throw Exception('API error: $message');
    }

    return AirQuality.fromJson(body);
  }
}
