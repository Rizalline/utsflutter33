import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilPage extends StatefulWidget {
final Function(bool) onThemeToggle;
const ProfilPage({super.key, required this.onThemeToggle});


  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  String _savedTheme = 'dark';
  Color _bgColor = const Color(0xFF0b0b0b);
  Color _textColor = Colors.white;
  Color _muted = const Color(0xFF9aa0a6);

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final t = prefs.getString('theme') ?? 'dark';
    _applyTheme(t);
  }

  void _applyTheme(String theme) {
    setState(() {
      _savedTheme = theme;
      if (theme == 'dark') {
        _bgColor = const Color(0xFF0b0b0b);
        _textColor = Colors.white;
        _muted = const Color(0xFF9aa0a6);
      } else {
        _bgColor = Colors.white;
        _textColor = const Color(0xFF0b0b0b);
        _muted = const Color(0xFF666666);
      }
    });
  }

  Future<void> _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final newTheme = _savedTheme == 'dark' ? 'light' : 'dark';
    await prefs.setString('theme', newTheme);
    _applyTheme(newTheme);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text('Profil', style: TextStyle(color: _textColor)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _textColor),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.brightness_6_outlined, color: _textColor),
            onPressed: _toggleTheme,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Foto profil
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: Colors.white.withOpacity(0.1), width: 2),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, offset: const Offset(0, 8)),
                  ],
                  image: const DecorationImage(
                    image: AssetImage('assets/images/IMG_20251105_231038.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Nama
              Text(
                'Rizal Efendi',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _textColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Mahasiswa Informatika & Desain Web',
                style: TextStyle(color: _muted, fontSize: 14),
              ),

              const SizedBox(height: 28),

              // Card Info
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: _savedTheme == 'dark'
                      ? Colors.white.withOpacity(0.03)
                      : Colors.black.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _infoRow(Icons.email_outlined, 'Email', 'rizal@example.com'),
                    const Divider(height: 24, thickness: 0.4),
                    _infoRow(Icons.phone_outlined, 'Telepon', '+62 812-3456-7890'),
                    const Divider(height: 24, thickness: 0.4),
                    _infoRow(Icons.location_on_outlined, 'Alamat', 'Semarang, Jawa Tengah'),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // Tombol kembali
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Dashboard'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _textColor,
                    foregroundColor: _bgColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: _textColor.withOpacity(0.9), size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: _muted, fontSize: 13)),
              const SizedBox(height: 2),
              Text(value, style: TextStyle(color: _textColor, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}
