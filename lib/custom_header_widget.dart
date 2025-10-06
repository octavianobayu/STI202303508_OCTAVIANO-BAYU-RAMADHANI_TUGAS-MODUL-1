import 'package:flutter/material.dart';

class CustomHeaderWidget extends StatelessWidget {
  final String title;

  const CustomHeaderWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Ambil lebar penuh
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      // Menggunakan Box Shadow untuk efek floating
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade700,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 0.8,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}