import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PengaturanPage extends StatefulWidget {
final Function(bool) onThemeToggle;
const PengaturanPage({super.key, required this.onThemeToggle});


  @override
  State<PengaturanPage> createState() => _PengaturanPageState();
}

class _PengaturanPageState extends State<PengaturanPage> {
  String _theme = 'dark';
  Color _bg = const Color(0xFF0b0b0b);
  Color _text = Colors.white;
  Color _muted = const Color(0xFF9aa0a6);
  bool _isDark = true;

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

  Future<void> _saveTheme(String t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', t);
  }

  void _applyTheme(String theme) {
    setState(() {
      _theme = theme;
      _isDark = theme == 'dark';
      if (theme == 'dark') {
        _bg = const Color(0xFF0b0b0b);
        _text = Colors.white;
        _muted = const Color(0xFF9aa0a6);
      } else {
        _bg = Colors.white;
        _text = const Color(0xFF0b0b0b);
        _muted = const Color(0xFF666666);
      }
    });
  }

  void _toggleTheme(bool value) {
    final t = value ? 'dark' : 'light';
    _saveTheme(t);
    _applyTheme(t);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.6),
        elevation: 0,
        title: Text(
          'Pengaturan',
          style: TextStyle(color: _text, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _text),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _theme == 'dark'
                ? Colors.white.withOpacity(0.05)
                : Colors.black.withOpacity(0.05),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _theme == 'dark'
                  ? Colors.white.withOpacity(0.03)
                  : Colors.black.withOpacity(0.05),
            ),
          ),
          child: Row(
            children: [
              Checkbox(
                value: _isDark,
                onChanged: (val) => _toggleTheme(val ?? true),
                activeColor: _text,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Mode Gelap / Terang',
                  style: TextStyle(color: _text, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
