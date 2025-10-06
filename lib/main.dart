import 'package:flutter/material.dart';
// Pastikan semua import file-file halaman Anda sudah benar
import 'column_page.dart';
import 'form_page.dart';
import 'hello_word_page.dart'; 
import 'row_page.dart';
import 'separated_widget_page.dart';
import 'state_example_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Dasar Demo',
      // Mengubah tema warna dasar menjadi Dark Blue
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white, // Warna teks AppBar
          elevation: 4,
        ),
      ),
      home: const MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisi daftar menu dan tujuannya
    final List<Map<String, dynamic>> menuItems = [
      {'title': 'Membuat Hello World', 'page': const HelloWorldPage(), 'icon': Icons.public},
      {'title': 'Membuat Widget Column', 'page': const ColumnPage(), 'icon': Icons.view_column},
      {'title': 'Membuat Widget Row', 'page': const RowPage(), 'icon': Icons.view_agenda},
      {'title': 'StatelessWidget & StatefulWidget', 'page': const StateExamplePage(), 'icon': Icons.swap_horiz},
      {'title': 'Membuat Form', 'page': const FormPage(), 'icon': Icons.input},
      {'title': 'Pemisahan Widget Kedalam fungsi-fungsi', 'page': const SeparatedWidgetPage(), 'icon': Icons.widgets_outlined},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Pembelajaran Flutter'),
      ),
      body: Container(
        // Menambahkan sedikit padding keseluruhan untuk estetika
        padding: const EdgeInsets.all(12.0), 
        child: ListView.builder(
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return _buildFancyMenuItem(context, item['title'] as String, item['page'] as Widget, item['icon'] as IconData);
          },
        ),
      ),
    );
  }

  // Fungsi untuk membuat item menu dengan desain Card
  Widget _buildFancyMenuItem(BuildContext context, String title, Widget page, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0), // Jarak antar card
      child: Card(
        elevation: 6, // Bayangan yang lebih menonjol
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15), // Sudut membulat
        ),
        child: InkWell(
          // InkWell memberikan efek riak saat di-tap
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
            child: Row(
              children: [
                Icon(icon, color: Colors.deepPurple, size: 30),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}