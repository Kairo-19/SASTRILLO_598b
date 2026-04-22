import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // variable declarations
  String title = "Welcome to my home lab.";
  final TextEditingController _number1Controller = TextEditingController();
  final TextEditingController _number2Controller = TextEditingController();
  double _result = 0.0;
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    _number1Controller.text = "0";
    _number2Controller.text = "0";
    _result = 0.0;
    _counter = 0;
  }

  double _parseInput(String value) {
    return double.tryParse(value) ?? 0.0;
  }

  void addNumbers() {
    final a = _parseInput(_number1Controller.text);
    final b = _parseInput(_number2Controller.text);
    setState(() {
      _result = a + b;
    });
  }

  void subtractNumbers() {
    final a = _parseInput(_number1Controller.text);
    final b = _parseInput(_number2Controller.text);
    setState(() {
      _result = a - b;
    });
  }

  void multiplyNumbers() {
    final a = _parseInput(_number1Controller.text);
    final b = _parseInput(_number2Controller.text);
    setState(() {
      _result = a * b;
    });
  }

  void _incrementCounter() {
    setState(() {
      _counter += 1;
    });
  }

  @override
  void dispose() {
    _number1Controller.dispose();
    _number2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text(title)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Huzz: $_counter', style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 12),
              ElevatedButton(onPressed: _incrementCounter, child: const Text('Huzz Obtained')),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                TextField(
                  controller: _number1Controller,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Number 1'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _number2Controller,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Number 2'),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(onPressed: addNumbers, child: const Text('Add')),
                    ElevatedButton(onPressed: subtractNumbers, child: const Text('Subtract')),
                    ElevatedButton(onPressed: multiplyNumbers, child: const Text('Multiply')),
                  ],
                ),
                const SizedBox(height: 20),
                Text('Result: $_result', style: const TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}