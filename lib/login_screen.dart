import 'package:flutter/material.dart';
import 'theme.dart';
import 'admin_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _user = TextEditingController();
  final _pass = TextEditingController();
  String _role = 'Admin';
  bool _hide = true;

  @override
  void dispose() {
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _login() {
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => AdminShell(role: _role, user: _user.text.trim()),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final ok = _user.text.trim().isNotEmpty && _pass.text.isNotEmpty;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF06402F), Color(0xFF0F8A66)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Panel(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.admin_panel_settings,
                        size: 48, color: kGreen),
                    const SizedBox(height: 12),
                    const Text('MBIslamic Admin',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: kInk)),
                    const SizedBox(height: 4),
                    const Text('Masuk untuk mengelola layanan',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: kMuted)),
                    const SizedBox(height: 28),
                    TextField(
                      controller: _user,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                          labelText: 'Nama pengguna',
                          border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _pass,
                      obscureText: _hide,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        labelText: 'Kata sandi',
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(
                              _hide ? Icons.visibility : Icons.visibility_off),
                          onPressed: () => setState(() => _hide = !_hide),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Peran',
                        style: TextStyle(fontSize: 13, color: kMuted)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final r in const ['Admin', 'Operator', 'Kepatuhan'])
                          ChoiceChip(
                            label: Text(r),
                            selected: _role == r,
                            selectedColor: const Color(0xFFDFF1E8),
                            onSelected: (_) => setState(() => _role = r),
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: ok ? _login : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kGreen,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Masuk'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Mode demo: belum ada verifikasi akun.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: kMuted)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
