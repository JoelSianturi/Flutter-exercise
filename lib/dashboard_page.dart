import 'package:flutter/material.dart';
import 'account_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // DefaultTabController adalah widget utama yang akan mengelola TabBar dan TabBarView
    return DefaultTabController(
      length: 4, // Jumlah tab yang kita miliki
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          // Ikon menu di kiri (drawer)
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AccountPage()),
              );
            },
          ),
          // Judul di tengah
          title: const Text(
            'Gig Manager',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          // Ikon aksi di kanan
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {
                /* Logika untuk pencarian */
              },
            ),
          ],
          // Tab Bar di bagian bawah AppBar
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.black,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Proyek'),
              Tab(text: 'Invoice'),
              Tab(text: 'Laporan'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Konten untuk setiap tab
            _buildOverviewTab(), // Kita akan fokus membangun tab ini
            const Center(child: Text('Halaman Proyek')), // Placeholder
            const Center(child: Text('Halaman Invoice')), // Placeholder
            const Center(child: Text('Halaman Laporan')), // Placeholder
          ],
        ),
      ),
    );
  }

  // Widget untuk membangun konten Tab "Overview"
  Widget _buildOverviewTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Kartu Utama dengan background gelap
        _buildMainCard(),
        const SizedBox(height: 24),

        // Judul untuk daftar aktivitas
        const Text(
          'Aktivitas Terbaru',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        // Daftar Aktivitas
        _buildActivityList(),
      ],
    );
  }

  // Widget untuk Kartu Utama (gelap)
  Widget _buildMainCard() {
    return Card(
      color: const Color(0xFF1F222A), // Warna gelap seperti di desain
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'PENDAPATAN BULAN INI',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 8),
            const Text(
              'Rp 12.500.000',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Divider(color: Colors.grey),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricItem('3', 'Proyek Aktif'),
                _buildMetricItem('5', 'Invoice Belum Dibayar'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget kecil untuk item metrik di dalam kartu utama
  Widget _buildMetricItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  // Widget untuk daftar aktivitas terbaru
  Widget _buildActivityList() {
    return Column(
      children: [
        _buildActivityTile(
          icon: Icons.design_services,
          color: Colors.blue,
          title: 'Proyek Desain Logo Selesai',
          subtitle: 'Klien: PT Sejahtera',
        ),
        const SizedBox(height: 12),
        _buildActivityTile(
          icon: Icons.receipt_long,
          color: Colors.green,
          title: 'Invoice #INV-002 Dibayar',
          subtitle: 'Rp 3.500.000',
        ),
        const SizedBox(height: 12),
        _buildActivityTile(
          icon: Icons.add_task,
          color: Colors.orange,
          title: 'Tugas Baru Ditambahkan',
          subtitle: 'Aplikasi Mobile Klien B',
        ),
      ],
    );
  }

  // Widget untuk satu baris item aktivitas
  Widget _buildActivityTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(subtitle, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
