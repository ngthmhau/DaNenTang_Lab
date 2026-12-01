import 'package:flutter/material.dart';

class Weather {
  const Weather(this.city, this.temperature, this.description, this.condition);
  factory Weather.fromJson(Map<String, dynamic> data) {
    final weather = (data['weather'] as List).first as Map<String, dynamic>;
    return Weather(
      data['name'] as String,
      (data['main']['temp'] as num).toDouble(),
      weather['description'] as String,
      weather['id'] as int,
    );
  }
  final String city;
  final double temperature;
  final String description;
  final int condition;
  IconData get icon => condition < 300
      ? Icons.thunderstorm
      : condition < 600
      ? Icons.water_drop
      : condition < 700
      ? Icons.ac_unit
      : condition < 800
      ? Icons.blur_on
      : condition == 800
      ? Icons.wb_sunny
      : Icons.cloud;
}
