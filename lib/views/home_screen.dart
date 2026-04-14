import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  
  final List<String> featuredCities = ['Hanoi', 'Ho Chi Minh City', 'Da Nang', 'Tokyo', 'Paris', 'New York'];
  
  final List<String> searchSuggestions = [
    'Hà Nội', 'Hồ Chí Minh', 'Đà Nẵng', 'Hải Phòng', 'Cần Thơ', 'Huế', 'Nha Trang', 'Đà Lạt'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('2224802010791 - Dự báo thời tiết', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 24),
            const Text(
              'Thành phố nổi bật',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(child: _buildFeaturedCitiesList()),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (textEditingValue.text.isEmpty) {
                return const Iterable<String>.empty();
              }
              return searchSuggestions.where((String option) {
                return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
              });
            },
            onSelected: (String selection) {
              _navigateToDetail(selection);
            },
            fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
              return TextField(
                controller: textEditingController,
                focusNode: focusNode,
                decoration: InputDecoration(
                  hintText: 'Nhập tên thành phố (vd: Hà Nội)...',
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
                onSubmitted: (value) => _navigateToDetail(value),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              // Xử lý tìm kiếm tay nếu cần
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedCitiesList() {
    return ListView.builder(
      itemCount: featuredCities.length,
      itemBuilder: (context, index) {
        return FutureBuilder<Weather>(
          future: _weatherService.fetchWeather(featuredCities[index]),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Card(child: ListTile(title: Text('Đang tải...')));
            } else if (snapshot.hasError) {
              return Card(
                child: ListTile(
                  title: Text('Lỗi tải dữ liệu', style: TextStyle(color: Colors.red)),
                  subtitle: Text(snapshot.error.toString()),
                ),
              );
            } else if (snapshot.hasData) {
              final weather = snapshot.data!;
              return _buildCityCard(weather);
            }
            return const SizedBox.shrink();
          },
        );
      },
    );
  }

  Widget _buildCityCard(Weather weather) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Image.network('https://openweathermap.org/img/wn/${weather.iconCode}.png'),
        title: Text(weather.cityName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(weather.description),
        trailing: Text(
          '${weather.temp.toStringAsFixed(1)}°C',
          style: const TextStyle(fontSize: 20, color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(weather: weather)),
        ),
      ),
    );
  }

  void _navigateToDetail(String cityName) async {
    try {
      final weather = await _weatherService.fetchWeather(cityName);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DetailScreen(weather: weather)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Không tìm thấy thành phố $cityName')));
    }
  }
}