import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'views/home_screen.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env"); // Load biến môi trường
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false, // Tắt cái nhãn Debug góc trên bên phải
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Giao diện hiện đại hơn
      ),
      home: HomeScreen(), // Chỗ này gọi màn hình HomeScreen mình đã code ở trên
    );
  }
}