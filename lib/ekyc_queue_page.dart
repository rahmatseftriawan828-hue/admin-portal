import 'package:flutter/material.dart';
import 'theme.dart';

class _Req {
  final String name;
  final String time;
  final String reason;
  _Req(this.name, this.time, this.reason);
}

class EkycQueuePage extends StatefulWidget {
  const EkycQueuePage({super.key});

  @override
  State<EkycQueuePage> createState() => _EkycQueuePageState();
}

class _EkycQueuePageState extends State<EkycQueuePage> {
  final _items = <_Req>[
    _Req('Ahmad Fauzi', '09.12', 'Wajah tidak cocok dengan foto KTP'),
    _Req('Nur Aisyah', '09.40', 'Foto KTP buram'),
    _Req('Rizky Pratama', '10.05', 'Verifikasi otomatis gagal 2 kali'),
    _Req('Dewi Lestari', '10.31', 'Minta verifikasi manual'),
  ];

  void _decide(_Req r, bool ok) {
    setState(() => _items.remove(r));
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${r.name} ${ok ? 'disetujui' : 'ditolak'}')));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle('Antrean eKYC',
            subtitle: '${_items.length} permohonan menunggu (data contoh)'),
        if (_items.isEmpty)
          const Panel(
              child: Text('Antrean kosong.',
                  style: TextStyle(color: kMuted, fontSize: 15))),
        for (final r in _items)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Panel(
              child: Wrap(
                spacing: 16,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFFDFF1E8),
                    child: Icon(Icons.person, color: kGreen),
                  ),
                                    ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.name,
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: kInk)),
                        const SizedBox(height: 2),
                        Text('${r.reason} • ${r.time}',
                            style: const TextStyle(
                                fontSize: 13, color: kMuted)),
                      ],
                    ),
                  ),
                  OutlinedButton(
                      onPressed: () => _decide(r, false),
                      child: const Text('Tolak')),
                  ElevatedButton(
                    onPressed: () => _decide(r, true),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: kGreen, foregroundColor: Colors.white),
                    child: const Text('Setujui'),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
