// lib/penjumlahan_pengurangan.dart
// Menu: Penjumlahan dan Pengurangan Dua Angka.

import 'package:flutter/material.dart';

class PenjumlahanPenguranganPage extends StatefulWidget {
  const PenjumlahanPenguranganPage({super.key});

  @override
  _PenjumlahanPenguranganPageState createState() =>
      _PenjumlahanPenguranganPageState();
}

class _PenjumlahanPenguranganPageState
    extends State<PenjumlahanPenguranganPage> {
  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();
  String _result = '';

  _DecimalNumber? _parseDecimal(String text) {
    final normalized = text.replaceAll(',', '.').trim();
    final match = RegExp(r'^([+-]?)(\d+)(?:\.(\d+))?$').firstMatch(normalized);
    if (match == null) return null;

    final sign = match.group(1) == '-' ? -1 : 1;
    final intPart = match.group(2) ?? '0';
    final fracPart = match.group(3) ?? '';
    final digits = '$intPart$fracPart';

    var value = BigInt.parse(digits);
    if (sign < 0) value = -value;
    return _DecimalNumber(value: value, scale: fracPart.length).normalized();
  }

  BigInt _pow10(int n) => BigInt.from(10).pow(n);

  _DecimalNumber _addDecimal(_DecimalNumber a, _DecimalNumber b) {
    final scale = a.scale > b.scale ? a.scale : b.scale;
    final aScaled = a.value * _pow10(scale - a.scale);
    final bScaled = b.value * _pow10(scale - b.scale);
    return _DecimalNumber(value: aScaled + bScaled, scale: scale).normalized();
  }

  _DecimalNumber _subDecimal(_DecimalNumber a, _DecimalNumber b) {
    final scale = a.scale > b.scale ? a.scale : b.scale;
    final aScaled = a.value * _pow10(scale - a.scale);
    final bScaled = b.value * _pow10(scale - b.scale);
    return _DecimalNumber(value: aScaled - bScaled, scale: scale).normalized();
  }

  _DecimalNumber _mulDecimal(_DecimalNumber a, _DecimalNumber b) {
    return _DecimalNumber(
      value: a.value * b.value,
      scale: a.scale + b.scale,
    ).normalized();
  }

  _DecimalNumber _divDecimal(
    _DecimalNumber a,
    _DecimalNumber b, {
    int precision = 30,
  }) {
    final numerator = a.value * _pow10(b.scale);
    final denominator = b.value * _pow10(a.scale);

    final denAbs = denominator.abs();
    final scaledNum = numerator.abs() * _pow10(precision);
    var quotient = scaledNum ~/ denAbs;

    final negative = (numerator.isNegative && !denominator.isNegative) ||
        (!numerator.isNegative && denominator.isNegative);
    if (negative) quotient = -quotient;

    return _DecimalNumber(value: quotient, scale: precision).normalized();
  }

  void _calculate(String operator) {
    setState(() {
      final firstText = _firstController.text.trim();
      final secondText = _secondController.text.trim();

      if (firstText.isEmpty || secondText.isEmpty) {
        _result = 'Input tidak valid. Masukkan angka yang benar.';
        return;
      }

      final a = _parseDecimal(firstText);
      final b = _parseDecimal(secondText);

      if (a == null || b == null) {
        _result = 'Input tidak valid. Masukkan angka yang benar.';
        return;
      }

      _DecimalNumber value;
      String opText;
      switch (operator) {
        case '+':
          value = _addDecimal(a, b);
          opText = 'Penjumlahan';
          break;
        case '-':
          value = _subDecimal(a, b);
          opText = 'Pengurangan';
          break;
        case '×':
          value = _mulDecimal(a, b);
          opText = 'Perkalian';
          break;
        case '÷':
          if (b.value == BigInt.zero) {
            _result = 'Tidak bisa membagi dengan 0.';
            return;
          }
          value = _divDecimal(a, b);
          opText = 'Pembagian';
          break;
        default:
          _result = 'Operator tidak dikenal.';
          return;
      }

      _result = '$opText: $firstText $operator $secondText = ${value.format()}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Sederhana'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _firstController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Angka pertama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _secondController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Angka kedua',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _calculate('+'),
                    child: const Text('+'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _calculate('-'),
                    child: const Text('-'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _calculate('×'),
                    child: const Text('×'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _calculate('÷'),
                    child: const Text('÷'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF1565C0)),
              ),
              child: Text(
                _result,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DecimalNumber {
  final BigInt value;
  final int scale;

  const _DecimalNumber({required this.value, required this.scale});

  _DecimalNumber normalized() {
    var v = value;
    var s = scale;
    while (s > 0 && v % BigInt.from(10) == BigInt.zero) {
      v ~/= BigInt.from(10);
      s--;
    }
    return _DecimalNumber(value: v, scale: s);
  }

  String format() {
    if (scale == 0) return value.toString();

    final isNegative = value.isNegative;
    final absValue = value.abs();
    final raw = absValue.toString().padLeft(scale + 1, '0');
    final intPart = raw.substring(0, raw.length - scale);
    final fracPart = raw.substring(raw.length - scale);
    final sign = isNegative ? '-' : '';
    return '$sign$intPart.$fracPart';
  }
}
