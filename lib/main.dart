import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();

  double result = 0;
  String error = '';

  double _getA() => double.tryParse(aController.text) ?? 0;
  double _getB() => double.tryParse(bController.text) ?? 0;

  void add() {
    setState(() {
      error = '';
      result = _getA() + _getB();
    });
  }

  void subtract() {
    setState(() {
      error = '';
      result = _getA() - _getB();
    });
  }

  void multiply() {
    setState(() {
      error = '';
      result = _getA() * _getB();
    });
  }

  void divide() {
    setState(() {
      if (_getB() == 0) {
        error = 'Không thể chia cho 0';
        return;
      }
      error = '';
      result = _getA() / _getB();
    });
  }

  void clearAll() {
    setState(() {
      aController.clear();
      bController.clear();
      result = 0;
      error = '';
    });
  }

  Widget buildButton(String text, VoidCallback onPressed) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: onPressed,
          child: Text(text, style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Số A'),
            ),
            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Số B'),
            ),
            const SizedBox(height: 20),

            if (error.isNotEmpty)
              Text(error, style: const TextStyle(color: Colors.red)),

            Text(
              'Kết quả: $result',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                buildButton('+', add),
                buildButton('-', subtract),
              ],
            ),
            Row(
              children: [
                buildButton('×', multiply),
                buildButton('÷', divide),
              ],
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: clearAll,
                child: const Text('CLEAR'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}