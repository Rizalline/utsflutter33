import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Login page yang meniru tampilan HTML asli.
/// - GIF: assets/images/3uihofhoihew.gif
/// - Kredensial: rizal / 12345
/// - Menyimpan 'logged' = true di SharedPreferences saat sukses
/// - Membaca & menerapkan theme ('dark' / 'light') dari SharedPreferences (key: 'theme')
class LoginPage extends StatefulWidget {
  final Function(bool) onThemeToggle; // ✅ Tambahan agar sinkron dengan main.dart
  const LoginPage({super.key, required this.onThemeToggle});


  

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // controller input
  final TextEditingController _userCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();
  

  // credentials sesuai HTML
  final String _user = 'rizal';
  final String _pass = '12345';

  // theme vars (sesuai HTML: default dark)
  Color _bgColor = const Color(0xFF0b0b0b);
  Color _cardText = Colors.white;
  Color _muted = const Color(0xFF9aa0a6);
  String _savedTheme = 'dark';

  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadThemeFromPrefs();
  }

  Future<void> _loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final t = prefs.getString('theme') ?? 'dark';
    _applyTheme(t);
  }

  void _applyTheme(String theme) {
    setState(() {
      _savedTheme = theme;
      if (theme == 'dark') {
        _bgColor = const Color(0xFF0b0b0b);
        _cardText = Colors.white;
        _muted = const Color(0xFF9aa0a6);
      } else {
        _bgColor = Colors.white;
        _cardText = const Color(0xFF0b0b0b);
        _muted = const Color(0xFF666666);
      }
    });
  }

  Future<void> _tryLogin() async {
    setState(() {
      _loading = true;
    });

    // delay supaya feel mirip HTML
    await Future.delayed(const Duration(milliseconds: 300));

    final u = _userCtrl.text.trim();
    final p = _passCtrl.text.trim();

    if (u == _user && p == _pass) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('logged', true);
      // biarkan app melakukan navigasi ke '/dashboard' (harus ada route di main.dart)
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      if (!mounted) return;
      // alert sederhana
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Gagal masuk'),
          content: const Text('Username atau password salah!'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
          ],
        ),
      );
    }

    setState(() {
      _loading = false;
    });
  }

  // Toggle theme dan simpan ke SharedPreferences (mirip behavior HTML)
  Future<void> _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final newTheme = _savedTheme == 'dark' ? 'light' : 'dark';
    await prefs.setString('theme', newTheme);
    _applyTheme(newTheme);
  }

  @override
  Widget build(BuildContext context) {
    // ukuran card max 480 (sesuai HTML)
    final maxWidth = 480.0;
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(32),
          child: GridTile(
            // menggunakan center layout mirip .wrap { place-items: center; }
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Container(
                  // card style: gradient, border-radius 14, shadow
                  padding: const EdgeInsets.all(36),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withOpacity(0.02),
                        Colors.white.withOpacity(0.01),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 30, offset: const Offset(0, 6)),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // logo GIF (30% width pada HTML) -> di Flutter kita batasi width relatif
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.3 > 140 ? 140 : MediaQuery.of(context).size.width * 0.3,
                        child: Image.asset('assets/images/3uihofhoihew.gif', fit: BoxFit.contain),
                      ),
                      const SizedBox(height: 12),

                      // "Selamat Datang"
                      Text(
                        'Selamat Datang',
                        style: TextStyle(
                          fontSize: 22,
                          letterSpacing: 0.2,
                          color: _cardText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // lead paragraph
                      Text(
                        'Masuk untuk melanjutkan ke Halaman berikutnya.',
                        style: TextStyle(color: _muted),
                      ),

                      const SizedBox(height: 18),

                      // Username label + input
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Username',
                          style: TextStyle(fontSize: 13, color: _muted),
                        ),
                      ),
                      const SizedBox(height: 6),
                      _buildTextField(controller: _userCtrl, hint: 'Masukkan username', textColor: _cardText, borderColor: Colors.white.withOpacity(0.04)),

                      const SizedBox(height: 12),

                      // Password label + input
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Password',
                          style: TextStyle(fontSize: 13, color: _muted),
                        ),
                      ),
                      const SizedBox(height: 6),
                      _buildTextField(controller: _passCtrl, hint: 'Password', obscure: true, textColor: _cardText, borderColor: Colors.white.withOpacity(0.04)),

                      const SizedBox(height: 18),

                      // Login button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _tryLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _cardText, // card text is white in dark mode => button white
                            foregroundColor: _bgColor, // text inside button (bg in html)
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: _loading
                              ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                              : const Text('Masuk', style: TextStyle(fontWeight: FontWeight.w600)),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // muted usage hint
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: 'Gunakan: ', style: TextStyle(color: _muted)),
                            const TextSpan(text: 'rizal / 12345', style: TextStyle(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),

                      // small row: theme toggle + label (meniru penyimpanan tema pada HTML)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Tema: ', style: TextStyle(color: _muted, fontSize: 13)),
                          TextButton(
                            onPressed: _toggleTheme,
                            child: Text(
                              _savedTheme == 'dark' ? 'Gelap' : 'Terang',
                              style: TextStyle(color: _cardText),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    required Color textColor,
    required Color borderColor,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      cursorColor: textColor,
      style: TextStyle(color: textColor, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: textColor.withOpacity(0.6)),
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor.withOpacity(0.9)),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }
}
