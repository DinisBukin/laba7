import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 1. Stateless Widget - обгортка додатка
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ContainerConfigurator(), // Викликаємо наш Stateful віджет
    );
  }
}

// 2. Stateful Widget - тут відбувається вся магія
class ContainerConfigurator extends StatefulWidget {
  const ContainerConfigurator({super.key});

  @override
  State<ContainerConfigurator> createState() => _ContainerConfiguratorState();
}

class _ContainerConfiguratorState extends State<ContainerConfigurator> {
  // Змінні стану (початкові значення)
  double _width = 100.0;
  double _height = 100.0;
  double _topRightRadius = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Варіант 1: Конфігуратор'),
      ),
      body: Column(
        children: [
          // Область відображення контейнера
          Expanded(
            child: Center(
              child: Container(
                width: _width,
                height: _height,
                decoration: BoxDecoration(
                  color: Colors.red, // Червоний колір за умовою
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(_topRightRadius), // Змінюємо тільки 1 кут
                  ),
                ),
              ),
            ),
          ),

          // Панель керування (повзунки)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Ширина контейнера:"),
                Slider(
                  value: _width,
                  min: 50.0,
                  max: 300.0,
                  onChanged: (value) {
                    setState(() {
                      _width = value;
                    });
                  },
                ),

                const Text("Висота контейнера:"),
                Slider(
                  value: _height,
                  min: 50.0,
                  max: 300.0,
                  onChanged: (value) {
                    setState(() {
                      _height = value;
                    });
                  },
                ),

                const Text("Радіус верхнього правого кутка:"),
                Slider(
                  value: _topRightRadius,
                  min: 0.0,
                  max: 150.0, // Максимум половина ширини для ефекту
                  onChanged: (value) {
                    setState(() {
                      _topRightRadius = value;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}