import 'package:flutter/material.dart';

class RowPage extends StatelessWidget {
  const RowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Row'),
      ),
      body: Center(
        child: Row(
          // mainAxisAlignment mengatur penempatan anak-anak di sumbu utama (horizontal)
          mainAxisAlignment: MainAxisAlignment.spaceAround, 
          // crossAxisAlignment mengatur penempatan anak-anak di sumbu silang (vertikal)
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              color: Colors.red,
              padding: const EdgeInsets.all(12.0),
              child: const Text('Kiri', style: TextStyle(color: Colors.white)),
            ),
            Container(
              color: Colors.green,
              padding: const EdgeInsets.all(12.0),
              child: const Text('Tengah', style: TextStyle(color: Colors.white)),
            ),
            Container(
              color: Colors.blue,
              padding: const EdgeInsets.all(12.0),
              child: const Text('Kanan', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}