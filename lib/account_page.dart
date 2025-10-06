import 'package:flutter/material.dart';
import 'login_page.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Data Dummy ---
    const String userName = "Joel Sianturi";
    const String userEmail = "joel.sianturi@example.com";
    // --------------------

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Akun Saya',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          // Bagian Header Profil
          _buildProfileHeader(userName, userEmail),
          const SizedBox(height: 30),

          // Bagian Menu Pengaturan
          _buildSettingsSection(),
          const SizedBox(height: 30),

          // Tombol Logout
          _buildLogoutButton(context),
        ],
      ),
    );
  }

  // Widget untuk Header Profil
  Widget _buildProfileHeader(String name, String email) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 50,
          // Nanti kita bisa ganti dengan gambar profil pengguna
          child: Icon(Icons.person, size: 50),
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(email, style: TextStyle(fontSize: 16, color: Colors.grey[600])),
      ],
    );
  }

  // Widget untuk bagian menu
  Widget _buildSettingsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildListTile(icon: Icons.person_outline, title: 'Edit Profil'),
          const Divider(height: 1),
          _buildListTile(icon: Icons.notifications_none, title: 'Notifikasi'),
          const Divider(height: 1),
          _buildListTile(icon: Icons.lock_outline, title: 'Keamanan'),
          const Divider(height: 1),
          _buildListTile(icon: Icons.help_outline, title: 'Bantuan & Dukungan'),
        ],
      ),
    );
  }

  // Widget helper untuk membuat ListTile
  Widget _buildListTile({required IconData icon, required String title}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {
        // Aksi untuk setiap item menu
      },
    );
  }

  // Widget untuk tombol logout
  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red[400],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16.0),
        ),
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
            (Route<dynamic> route) => false,
          );
        },
        child: const Text(
          'Logout',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
