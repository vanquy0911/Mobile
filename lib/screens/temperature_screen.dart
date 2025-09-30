import 'package:flutter/material.dart';

class TemperatureConverterScreen extends StatefulWidget {
  @override
  _TemperatureConverterScreenState createState() =>
      _TemperatureConverterScreenState();
}

class _TemperatureConverterScreenState
    extends State<TemperatureConverterScreen> {
  final TextEditingController _controller = TextEditingController();
  double? _convertedTemperature;
  bool _isCelsiusToFahrenheit = true;
  String? _errorMessage;

  void _convertTemperature() {
    setState(() {
      _errorMessage = null; // Reset error message
      final input = double.tryParse(_controller.text);
      if (input != null) {
        if (_isCelsiusToFahrenheit) {
          _convertedTemperature = input * 9 / 5 + 32; // C -> F
        } else {
          _convertedTemperature = (input - 32) * 5 / 9; // F -> C
        }
        _isCelsiusToFahrenheit = !_isCelsiusToFahrenheit;
      } else {
        _errorMessage = 'Vui lòng nhập một số hợp lệ.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chuyển đổi nhiệt độ')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Nhập nhiệt độ:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Nhập nhiệt độ',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
            const SizedBox(height: 20),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            const SizedBox(height: 10),
            Text(
              _convertedTemperature == null
                  ? 'Kết quả sẽ hiển thị ở đây'
                  : _isCelsiusToFahrenheit
                  ? 'Nhiệt độ F là: ${_convertedTemperature!.toStringAsFixed(1)}°F'
                  : 'Nhiệt độ C là: ${_convertedTemperature!.toStringAsFixed(1)}°C',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _convertTemperature,
        child: const Icon(Icons.thermostat),
      ),
    );
  }
}
