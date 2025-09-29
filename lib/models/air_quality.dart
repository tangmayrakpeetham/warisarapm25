
class AirQuality {
  final int aqi;
  final String city;
  final double? temperatureC;

  AirQuality({
    required this.aqi,
    required this.city,
    required this.temperatureC,
  });

  factory AirQuality.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    final aqiRaw = data['aqi'];
    int aqi = -1;
    if (aqiRaw is int) aqi = aqiRaw;
    else if (aqiRaw is String) aqi = int.tryParse(aqiRaw) ?? -1;

    String cityName = 'Unknown';
    final cityObj = data['city'] as Map<String, dynamic>?;
    if (cityObj != null) {
      cityName = (cityObj['name'] ?? cityObj['name'])?.toString() ?? 'Unknown';
    }

    double? temp;
    try {
      final iaqi = data['iaqi'] as Map<String, dynamic>?;
      if (iaqi != null && iaqi['t'] != null) {
        final tObj = iaqi['t'] as Map<String, dynamic>?;
        final v = tObj?['v'];
        if (v != null) {
          temp = (v is num) ? v.toDouble() : double.tryParse(v.toString());
        }
      }
    } catch (_) {
      temp = null;
    }

    return AirQuality(aqi: aqi, city: cityName, temperatureC: temp);
  }
}
