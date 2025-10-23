import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LDSW - Widgets Básicos',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Widgets Básicos: Text, Row, Column, Stack y Container'),
          backgroundColor: Colors.blueAccent,
        ),
        body: const WidgetsDemo(),
      ),
    );
  }
}

class WidgetsDemo extends StatelessWidget {
  const WidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // TEXT WIDGET
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Hola, soy Paola y este es mi primer ejemplo de widgets básicos.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),

          // ROW WIDGET
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.favorite, color: Colors.pink, size: 40),
              Icon(Icons.star, color: Colors.amber, size: 40),
              Icon(Icons.thumb_up, color: Colors.blue, size: 40),
            ],
          ),

          const SizedBox(height: 20),

          // COLUMN WIDGET
          Column(
            children: const [
              Text('Primera línea de texto'),
              Text('Segunda línea de texto'),
              Text('Tercera línea de texto'),
            ],
          ),

          const SizedBox(height: 20),

          // CONTAINER WIDGET
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.lightBlue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blueAccent, width: 2),
            ),
            child: const Text(
              'Este es un Container con padding, margin, color y bordes redondeados.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 20),

          // STACK WIDGET
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 150,
                height: 150,
                color: Colors.lightGreen,
              ),
              Container(
                width: 100,
                height: 100,
                color: Colors.greenAccent,
              ),
              const Text(
                'Stack',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
