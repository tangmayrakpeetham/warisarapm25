
import 'package:flutter/material.dart';

Color aqiColor(int aqi) {
  if (aqi <= 50) return const Color.fromARGB(255, 159, 226, 161);
  if (aqi <= 100) return const Color.fromARGB(255, 247, 238, 164);
  if (aqi <= 150) return const Color.fromARGB(255, 247, 180, 79);
  if (aqi <= 200) return const Color.fromARGB(255, 252, 102, 91);
  if (aqi <= 300) return const Color.fromARGB(255, 203, 63, 228);
  return const Color.fromARGB(255, 155, 110, 93);
}

String aqiLabel(int aqi) {
  if (aqi <= 50) return 'Good';
  if (aqi <= 100) return 'Moderate';
  if (aqi <= 150) return 'Unhealthy for Sensitive';
  if (aqi <= 200) return 'Unhealthy';
  if (aqi <= 300) return 'Very Unhealthy';
  return 'Hazardous';
}
