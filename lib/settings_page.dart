import 'package:flutter/material.dart';
import 'theme.dart';

class _Adm {
  final String name;
  final String role;
  bool on;
  _Adm(this.name, this.role, this.on);
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _qris = TextEditingController(text: '10000000');
  final _daily = TextEditingController(text: '50000000');
  final _fee = TextEditingController(text: '2500');
  bool _maint = false;
  bool _pinBig = true;
  bool _mail = true;
  final _users = <_Adm>[
    _Adm('admin01', 'Admin', true),
    _Adm('operator01', 'Operator', true),
    _Adm('kepatuhan01', 'Kepatuhan', false),
  ];

  @override
  void dispose() {
    _qris.dispose();
    _daily.dispose();
    _fee.dispose();
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: c,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
              labelText: label, border: const OutlineInputBorder()),
        ),
      );

  Widget _title(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Text(t,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Pengaturan',
            subtitle: 'Limit, biaya, dan pengguna admin (data contoh)'),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title('Limit dan biaya'),
                    _field(_qris, 'Limit per transaksi QRIS (Rp)'),
                    _field(_daily, 'Limit harian per nasabah (Rp)'),
                    _field(_fee, 'Biaya admin transfer antar bank (Rp)'),
                    ElevatedButton(
                      onPressed: () => ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(
                              content: Text('Pengaturan disimpan (demo)'))),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: kGreen,
                          foregroundColor: Colors.white),
                      child: const Text('Simpan'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title('Keamanan dan layanan'),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      activeTrackColor: kGreen,
                      title: const Text('Mode pemeliharaan'),
                      value: _maint,
                      onChanged: (v) => setState(() => _maint = v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      activeTrackColor: kGreen,
                      title: const Text('Wajib PIN untuk transaksi besar'),
                      value: _pinBig,
                      onChanged: (v) => setState(() => _pinBig = v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      activeTrackColor: kGreen,
                      title: const Text('Kirim notifikasi email ke nasabah'),
                      value: _mail,
                      onChanged: (v) => setState(() => _mail = v),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _title('Pengguna admin'),
                    for (final u in _users)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color(0xFFDFF1E8),
                              child: Icon(Icons.person, color: kGreen),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(u.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: kInk)),
                                  Text(u.role,
                                      style: const TextStyle(
                                          fontSize: 12, color: kMuted)),
                                ],
                              ),
                            ),
                            Switch(
                              value: u.on,
                              activeTrackColor: kGreen,
                              onChanged: (v) => setState(() => u.on = v),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
