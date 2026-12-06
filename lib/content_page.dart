import 'package:flutter/material.dart';
import 'theme.dart';

class ContentPage extends StatefulWidget {
  const ContentPage({super.key});

  @override
  State<ContentPage> createState() => _ContentPageState();
}

class _ContentPageState extends State<ContentPage> {
  int _tab = 0;
  int _target = 0;
  final _title = TextEditingController();
  final _msg = TextEditingController();
  final _q = TextEditingController();
  final _a = TextEditingController();
  final _sent = <String>[];
  final _faqs = <List<String>>[
    [
      'Bagaimana cara transfer ke bank lain?',
      'Buka menu Transfer, pilih Ke Rekening Lain, lalu isi data penerima.'
    ],
    [
      'Berapa biaya transfer antar bank?',
      'Biaya admin transfer antar bank Rp2.500 per transaksi.'
    ],
    [
      'Bagaimana cara membayar dengan QRIS?',
      'Buka menu QRIS, pindai kode, periksa nominal, lalu masukkan PIN.'
    ],
  ];

  static const _targets = ['Semua nasabah', 'Nasabah aktif', 'Nasabah baru'];

  @override
  void dispose() {
    _title.dispose();
    _msg.dispose();
    _q.dispose();
    _a.dispose();
    super.dispose();
  }

  void _send() {
    if (_title.text.trim().isEmpty || _msg.text.trim().isEmpty) return;
    setState(() {
      _sent.insert(0, '${_title.text.trim()} • ${_targets[_target]}');
      _title.clear();
      _msg.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pengumuman terkirim (demo)')));
  }

  void _addFaq() {
    if (_q.text.trim().isEmpty || _a.text.trim().isEmpty) return;
    setState(() {
      _faqs.add([_q.text.trim(), _a.text.trim()]);
      _q.clear();
      _a.clear();
    });
  }

  Widget _announce() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Kirim pengumuman',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
              const SizedBox(height: 14),
              TextField(
                controller: _title,
                decoration: const InputDecoration(
                    labelText: 'Judul', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _msg,
                maxLines: 4,
                decoration: const InputDecoration(
                    labelText: 'Isi pesan', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var i = 0; i < _targets.length; i++)
                    ChoiceChip(
                      label: Text(_targets[i]),
                      selected: _target == i,
                      selectedColor: const Color(0xFFDFF1E8),
                      onSelected: (_) => setState(() => _target = i),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _send,
                style: ElevatedButton.styleFrom(
                    backgroundColor: kGreen, foregroundColor: Colors.white),
                icon: const Icon(Icons.send),
                label: const Text('Kirim'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Riwayat pengumuman',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
              const SizedBox(height: 10),
              if (_sent.isEmpty)
                const Text('Belum ada pengumuman.',
                    style: TextStyle(color: kMuted)),
              for (final s in _sent)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.campaign, color: kOrange, size: 20),
                      const SizedBox(width: 10),
                      Expanded(child: Text(s)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _faq() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Tambah FAQ',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
              const SizedBox(height: 14),
              TextField(
                controller: _q,
                decoration: const InputDecoration(
                    labelText: 'Pertanyaan', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _a,
                maxLines: 3,
                decoration: const InputDecoration(
                    labelText: 'Jawaban', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _addFaq,
                style: ElevatedButton.styleFrom(
                    backgroundColor: kGreen, foregroundColor: Colors.white),
                icon: const Icon(Icons.add),
                label: const Text('Tambah'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < _faqs.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Panel(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_faqs[i][0],
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: kInk)),
                        const SizedBox(height: 4),
                        Text(_faqs[i][1],
                            style: const TextStyle(
                                fontSize: 13, color: kMuted)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => _faqs.removeAt(i)),
                    icon: const Icon(Icons.delete_outline, color: kRose),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Notifikasi dan Konten',
            subtitle: 'Kirim pengumuman dan kelola FAQ (data contoh)'),
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Pengumuman'),
              selected: _tab == 0,
              selectedColor: const Color(0xFFDFF1E8),
              onSelected: (_) => setState(() => _tab = 0),
            ),
            ChoiceChip(
              label: const Text('FAQ'),
              selected: _tab == 1,
              selectedColor: const Color(0xFFDFF1E8),
              onSelected: (_) => setState(() => _tab = 1),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_tab == 0) _announce() else _faq(),
      ],
    );
  }
}
