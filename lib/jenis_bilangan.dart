import 'package:flutter/material.dart';

class JenisBilanganPage extends StatefulWidget {
  const JenisBilanganPage({super.key});

  @override
  _JenisBilanganPageState createState() => _JenisBilanganPageState();
}

class _JenisBilanganPageState extends State<JenisBilanganPage> {
  final TextEditingController _controller = TextEditingController();

  String _result = '';
  String _primeResult = '';
  String _parityResult = '';
  String _decimalResult = '';

  // Cek bilangan prima
  bool _isPrime(int number) {
    if (number < 2) return false;
    for (int i = 2; i <= number ~/ 2; i++) {
      if (number % i == 0) return false;
    }
    return true;
  }

  String _getParity(int number) {
    return number % 2 == 0 ? 'Genap' : 'Ganjil';
  }

  void _checkNumber() {
    setState(() {
      _result = '';
      _primeResult = '';
      _parityResult = '';
      _decimalResult = '';

      String inputText = _controller.text;

      if (inputText.isEmpty) {
        _result = 'Masukkan angka terlebih dahulu!';
        return;
      }

      double? inputValue = double.tryParse(inputText);
      if (inputValue == null) {
        _result = 'Input tidak valid!';
        return;
      }

      if (inputValue % 1 != 0) {
        _decimalResult = '$inputValue adalah bilangan Desimal';
        _parityResult = 'Ganjil/Genap hanya berlaku untuk bilangan bulat';
        _primeResult = 'Bilangan prima hanya berlaku untuk bilangan bulat';
        return;
      }

      final number = inputValue.toInt();
      _decimalResult = '$number bukan bilangan Desimal';
      _parityResult = '$number adalah bilangan ${_getParity(number)}';
      _primeResult = _isPrime(number)
          ? '$number adalah bilangan Prima'
          : '$number bukan bilangan Prima';
    });
  }

  // Widget hasil tampilan baris per baris
  Widget _buildResultRow(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline,
              size: 24, color: Colors.blue), // Ikon seragam
          SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Input Bilangan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Masukkan bilangan',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _checkNumber,
              child: Text('Cek Bilangan'),
            ),
            SizedBox(height: 20),
            _result.isNotEmpty
                ? Text(
                    _result,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_decimalResult.isNotEmpty)
                        _buildResultRow('Bilangan Desimal: $_decimalResult'),
                      if (_parityResult.isNotEmpty)
                        _buildResultRow('Ganjil/Genap: $_parityResult'),
                      if (_primeResult.isNotEmpty)
                        _buildResultRow('Bilangan Prima: $_primeResult'),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
