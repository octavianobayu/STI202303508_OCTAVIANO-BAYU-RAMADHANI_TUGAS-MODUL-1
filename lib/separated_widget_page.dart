import 'package:flutter/material.dart';
// Import widget-widget yang baru dibuat
import 'custom_header_widget.dart'; 
import 'custom_list_item.dart';

class SeparatedWidgetPage extends StatelessWidget {
  const SeparatedWidgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pemisahan Widget ke Widget'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: <Widget>[
          // Menggunakan CustomHeaderWidget
          const CustomHeaderWidget(
            title: 'Refactoring: Widget ke File Terpisah',
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 15.0),
              children: <Widget>[
                // Menggunakan CustomListItem (bisa dipencet!)
                CustomListItem(
                  icon: Icons.person, 
                  title: 'Profil Pengguna', 
                  subtitle: 'Menampilkan dan mengedit data pengguna.',
                  onTap: () {
                    // Logika yang dijalankan saat tombol dipencet
                    _showTapMessage(context, 'Profil Pengguna');
                  },
                ),
                
                CustomListItem(
                  icon: Icons.settings, 
                  title: 'Pengaturan Aplikasi', 
                  subtitle: 'Mengubah preferensi dan tema sistem.',
                  onTap: () {
                    _showTapMessage(context, 'Pengaturan Aplikasi');
                  },
                ),
                
                CustomListItem(
                  icon: Icons.notifications, 
                  title: 'Notifikasi', 
                  subtitle: 'Riwayat semua pemberitahuan terbaru.',
                  onTap: () {
                    _showTapMessage(context, 'Notifikasi');
                  },
                ),
                
                // Item terakhir dengan sedikit jarak atas
                const Padding(
                  padding: EdgeInsets.only(top: 10.0), 
                  child: Divider(),
                ),

                CustomListItem(
                  icon: Icons.logout, 
                  title: 'Keluar Akun', 
                  subtitle: 'Mengakhiri sesi pengguna Anda saat ini.',
                  onTap: () {
                    _showTapMessage(context, 'Keluar Akun');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  // Fungsi sederhana untuk menampilkan pesan saat item di-tap
  void _showTapMessage(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title berhasil di-tap!'),
        duration: const Duration(milliseconds: 600),
      ),
    );
  }
}