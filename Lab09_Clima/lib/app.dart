import 'package:flutter/material.dart';

import 'networking.dart';
import 'weather_model.dart';
import 'location.dart';

class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Clima',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF102C4A),
    ),
    home: const WeatherPage(),
  );
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});
  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _service = WeatherService();
  final _city = TextEditingController(text: 'Hanoi,VN');
  final _key = TextEditingController(
    text: const String.fromEnvironment('OPENWEATHER_API_KEY'),
  );
  Weather? _weather;
  bool _loading = false;
  String? _error;
  Future<void> _load({bool useLocation = false}) async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    if (_key.text.trim().isEmpty ||
        (!useLocation && _city.text.trim().isEmpty)) {
      setState(() => _error = 'Nhập API key và tên thành phố trước khi tìm.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      late final Weather result;
      if (useLocation) {
        final position = await currentLocation();
        result = await _service.byPosition(
          position.latitude,
          position.longitude,
          _key.text,
        );
      } else {
        result = await _service.byCity(_city.text.trim(), _key.text);
      }
      if (mounted) setState(() => _weather = result);
    } catch (error) {
      if (mounted) {
        setState(
          () => _error = error.toString().replaceFirst('Exception: ', ''),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _city.dispose();
    _key.dispose();
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Clima'), centerTitle: true),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              TextField(
                controller: _key,
                obscureText: true,
                autocorrect: false,
                enableSuggestions: false,
                decoration: const InputDecoration(
                  labelText: 'OpenWeatherMap API key',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _city,
                onSubmitted: (_) => _load(),
                decoration: const InputDecoration(
                  labelText: 'Thành phố',
                  hintText: 'Hanoi,VN',
                  prefixIcon: Icon(Icons.location_city),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _loading ? null : () => _load(),
                    icon: const Icon(Icons.search),
                    label: const Text('TÌM THỜI TIẾT'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _loading ? null : () => _load(useLocation: true),
                    icon: const Icon(Icons.my_location),
                    label: const Text('VỊ TRÍ CỦA TÔI'),
                  ),
                ],
              ),
              if (_loading)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    _error!,
                    style: const TextStyle(color: Colors.orangeAccent),
                  ),
                ),
              if (_weather != null) ...[
                if (_error != null || _loading)
                  const Text('Kết quả lần tìm thành công trước:'),
                const SizedBox(height: 32),
                Icon(_weather!.icon, size: 100, color: Colors.amberAccent),
                Text(
                  '${_weather!.temperature.round()}°C',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _weather!.city,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 32),
                ),
                Text(
                  _weather!.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Nguồn: OpenWeatherMap',
                  textAlign: TextAlign.center,
                ),
              ] else if (!_loading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Text(
                    'Nhập API key của bạn rồi tìm một thành phố hoặc dùng vị trí hiện tại.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
