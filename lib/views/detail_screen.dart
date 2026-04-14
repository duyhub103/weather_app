import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class DetailScreen extends StatelessWidget {
  final Weather weather;

  const DetailScreen({Key? key, required this.weather}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)], // Màu gradient xanh
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Text(
                weather.cityName,
                style: const TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Image.network(
                'https://openweathermap.org/img/wn/${weather.iconCode}@4x.png',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
              Text(
                '${weather.temp.toStringAsFixed(1)}°',
                style: const TextStyle(fontSize: 80, color: Colors.white, fontWeight: FontWeight.w300),
              ),
              Text(
                weather.description.toUpperCase(),
                style: const TextStyle(fontSize: 20, color: Colors.white, letterSpacing: 2),
              ),
              const Spacer(),
              _buildDetailsCard(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDetailItem(Icons.thermostat, 'Cảm giác', '${weather.feelsLike.toStringAsFixed(1)}°C'),
              _buildDetailItem(Icons.water_drop, 'Độ ẩm', '${weather.humidity}%'),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDetailItem(Icons.air, 'Sức gió', '${weather.windSpeed} m/s'),
              _buildDetailItem(Icons.speed, 'Áp suất', '${weather.pressure} hPa'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 28),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}