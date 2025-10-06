import 'package:flutter/material.dart';

class StateExamplePage extends StatelessWidget {
  const StateExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateless & Stateful Widget'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const <Widget>[
            // Contoh StatelessWidget: Konten tidak berubah
            StaticWidget(), 
            Divider(height: 50),
            // Contoh StatefulWidget: Konten berubah saat interaksi
            CounterWidget(), 
          ],
        ),
      ),
    );
  }
}

// StatelessWidget: Tidak memiliki state yang berubah
class StaticWidget extends StatelessWidget {
  const StaticWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[300],
      child: Column(
        children: const [
          Text('Ini adalah StatelessWidget', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('Teks ini tidak akan berubah.', style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

// StatefulWidget: Memiliki state yang dapat berubah
class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0; // State (data yang dapat berubah)

  // Fungsi untuk mengubah state dan memicu rebuild
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.lightBlue[100],
      child: Column(
        children: <Widget>[
          const Text(
            'Ini adalah StatefulWidget', 
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            'Nilai hitungan: $_counter', // Tampilkan state
            style: const TextStyle(fontSize: 24, color: Colors.blue),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _incrementCounter, // Panggil fungsi yang mengubah state
            child: const Text('Tambah Nilai'),
          ),
        ],
      ),
    );
  }
}