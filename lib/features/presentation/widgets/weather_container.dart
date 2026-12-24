
import 'package:flutter/material.dart';
import '../../data/models/weather.dart';

class WeatherContainer extends StatelessWidget {
  final Weather weather;

  const WeatherContainer({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            weather.getWeatherIcon(),
            style: const TextStyle(fontSize: 70),
          ),
          const SizedBox(height: 20),
          Text(
            weather.cityName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "${weather.temperature.toStringAsFixed(0)}°C",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 52,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            weather.description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Humidity: ${weather.humidity}%",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Wind: ${weather.windSpeed} km/h",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Feels like: ${weather.feelsLike}°C",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}