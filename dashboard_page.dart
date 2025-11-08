import 'package:flutter/material.dart';
import 'data_page.dart';
import 'profil_page.dart';
import 'pengaturan_page.dart';

class DashboardPage extends StatelessWidget {
  final Function(bool) onThemeToggle;
  const DashboardPage({Key? key, required this.onThemeToggle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Tidak ada notifikasi baru.")),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // GIF header
          Padding(
            padding: const EdgeInsets.all(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/images/amelia-watson-loml.gif',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Menu cards horizontal
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                _buildMenuCard(
                  context,
                  Icons.table_chart_rounded,
                  "Data",
                  DataPage(),
                  isDark,
                ),
                _buildMenuCard(
                  context,
                  Icons.person_rounded,
                  "Profil",
                  ProfilPage(onThemeToggle: onThemeToggle),
                  isDark,
                ),
                _buildMenuCard(
                  context,
                  Icons.settings_rounded,
                  "Pengaturan",
                  PengaturanPage(onThemeToggle: onThemeToggle),
                  isDark,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, IconData icon, String label, Widget page, bool isDark) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        width: 120,
        height: 100,
        decoration: BoxDecoration(
          color: isDark ? Colors.transparent : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.withOpacity(0.4), width: 1.2),
          boxShadow: [
            if (!isDark) BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6, offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: isDark ? Colors.white : Colors.black),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}
