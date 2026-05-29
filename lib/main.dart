import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      home: CounterApp(),
    );
  }
}

class CounterApp extends StatefulWidget {
  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _previousCounter = 0;
  int _counter = 0;

  void incrementCounter() {
    int newValue = _counter + 1;
    if (newValue > 10) {
      return;
    }
    setState(() {
      _previousCounter = _counter;
      _counter = newValue;
    });
  }

  void decreaseCounter() {
    int newValue = _counter - 1;
    if (newValue < -10) {
      return;
    }
    setState(() {
      _previousCounter = _counter;
      _counter = newValue;
    });
  }

  void resetCounter() {
    setState(() {
      _previousCounter = _counter;
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(
            'Предыдущее значение: $_previousCounter',
            style: TextStyle(color: Colors.black),
          ),
          Text(
            '$_counter',
            style: TextStyle(
              fontSize: 70,
              fontWeight: FontWeight.bold,
              color: _counter > 0
                  ? Colors.green
                  : _counter < 0
                  ? Colors.red
                  : Colors.blue,
            ),
          ),
          Text(
            _counter > 0
                ? 'Положительное'
                : _counter < 0
                ? 'Отрицательное'
                : 'Ноль',
            style: const TextStyle(fontSize: 20, color: Colors.black),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                child: Text("Увеличить", style: TextStyle(fontSize: 22)),
                onPressed: incrementCounter,
              ),
              ElevatedButton(
                child: Text("Уменьшить", style: TextStyle(fontSize: 22)),
                onPressed: decreaseCounter,
              ),
              ElevatedButton(
                child: Text("Сбросить", style: TextStyle(fontSize: 22)),
                onPressed: resetCounter,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
