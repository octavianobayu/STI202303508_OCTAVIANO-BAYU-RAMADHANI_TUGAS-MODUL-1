import 'package:flutter/material.dart';

class ColumnPage extends StatelessWidget {
  const ColumnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Column'),
      ),
      body: Center(
        child: Column(
          // mainAxisAlignment mengatur penempatan anak-anak di sumbu utama (vertikal)
          mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment mengatur penempatan anak-anak di sumbu silang (horizontal)
          crossAxisAlignment: CrossAxisAlignment.center, 
          children: <Widget>[
            Container(
              color: Colors.red,
              padding: const EdgeInsets.all(12.0),
              child: const Text('Item 1 (Atas)', style: TextStyle(color: Colors.white)),
            ),
            Container(
              color: Colors.green,
              padding: const EdgeInsets.all(12.0),
              child: const Text('Item 2 (Tengah)', style: TextStyle(color: Colors.white)),
            ),
            Container(
              color: Colors.blue,
              padding: const EdgeInsets.all(12.0),
              child: const Text('Item 3 (Bawah)', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}