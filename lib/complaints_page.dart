import 'package:flutter/material.dart';
import 'theme.dart';

class _Case {
  final String id;
  final String title;
  final String customer;
  final String category;
  final String text;
  String status;
  _Case(this.id, this.title, this.customer, this.category, this.text,
      this.status);
}

Color _sc(String s) {
  switch (s) {
    case 'Selesai':
      return kGreen;
    case 'Diproses':
      return kBlue;
    default:
      return kOrange;
  }
}

class ComplaintsPage extends StatefulWidget {
  const ComplaintsPage({super.key});

  @override
  State<ComplaintsPage> createState() => _ComplaintsPageState();
}

class _ComplaintsPageState extends State<ComplaintsPage> {
  final _cases = <_Case>[
    _Case('KLH-0014', 'Transfer tertunda', 'Siti Rahma', 'Transaksi',
        'Transfer Rp500.000 belum diterima penerima sejak pagi.', 'Baru'),
    _Case('KLH-0013', 'Tidak bisa login', 'Budi Santoso', 'Akun',
        'Aplikasi menolak PIN meskipun sudah benar.', 'Diproses'),
    _Case('KLH-0012', 'Biaya admin tidak sesuai', 'Dewi Lestari', 'Transaksi',
        'Biaya admin terpotong dua kali.', 'Baru'),
    _Case('KLH-0011', 'Notifikasi tidak muncul', 'Rizky Pratama', 'Aplikasi',
        'Tidak ada notifikasi setelah transfer.', 'Selesai'),
  ];
  String _filter = 'Semua';

  void _reply(_Case c) {
    final ctrl = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Balas ${c.id}'),
        content: TextField(
          controller: ctrl,
          maxLines: 4,
          decoration: const InputDecoration(
              hintText: 'Tulis balasan', border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Balasan terkirim (demo)')));
            },
            child: const Text('Kirim'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _cases
        .where((c) => _filter == 'Semua' || c.status == _filter)
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Keluhan',
            subtitle: 'Tangani keluhan nasabah (data contoh)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final f in const ['Semua', 'Baru', 'Diproses', 'Selesai'])
              ChoiceChip(
                label: Text(f),
                selected: _filter == f,
                selectedColor: const Color(0xFFDFF1E8),
                onSelected: (_) => setState(() => _filter = f),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (list.isEmpty)
          const Panel(
              child: Text('Tidak ada keluhan.',
                  style: TextStyle(color: kMuted))),
        for (final c in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(c.title,
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: kInk)),
                      ),
                      PopupMenuButton<String>(
                        onSelected: (v) => setState(() => c.status = v),
                        itemBuilder: (_) => [
                          for (final s in const ['Baru', 'Diproses', 'Selesai'])
                            PopupMenuItem<String>(value: s, child: Text(s)),
                        ],
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            StatusChip(c.status, _sc(c.status)),
                            const Icon(Icons.arrow_drop_down, color: kMuted),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('${c.id} • ${c.customer} • ${c.category}',
                      style: const TextStyle(fontSize: 12, color: kMuted)),
                  const SizedBox(height: 10),
                  Text(c.text,
                      style: const TextStyle(fontSize: 14, color: kInk)),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => _reply(c),
                      icon: const Icon(Icons.reply),
                      label: const Text('Balas'),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
