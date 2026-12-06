import 'package:flutter/material.dart';
import 'theme.dart';

class _Diff {
  final String ref;
  final int amount;
  final int kind;
  _Diff(this.ref, this.amount, this.kind);
}

class ReconPage extends StatefulWidget {
  const ReconPage({super.key});

  @override
  State<ReconPage> createState() => _ReconPageState();
}

class _ReconPageState extends State<ReconPage> {
  final _items = <_Diff>[
    _Diff('QR-20261205-0412', 25000, 0),
    _Diff('QR-20261205-0877', 150000, 0),
    _Diff('QR-20261205-1190', 42000, 0),
    _Diff('QR-20261205-1301', 80000, 1),
  ];

  Widget _card(String label, String value, IconData icon, List<Color> colors) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 220, maxWidth: 340),
      child: GradientCard(
        colors: colors,
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(50),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          color: Colors.white.withAlpha(215), fontSize: 13)),
                  Text(value,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _act(_Diff d) {
    setState(() => _items.remove(d));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(d.kind == 0
            ? 'Reversal diajukan untuk ${d.ref}'
            : 'Penelusuran dibuka untuk ${d.ref}')));
  }

  @override
  Widget build(BuildContext context) {
    final a = _items.where((e) => e.kind == 0).length;
    final b = _items.where((e) => e.kind == 1).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Rekonsiliasi QRIS',
            subtitle: 'Mencocokkan file penyelesaian dengan transaksi (data contoh)'),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _card('Cocok', '1.248', Icons.check_circle_rounded,
                const [Color(0xFF0B5D45), Color(0xFF1AA37A)]),
            _card('Terdebet, tidak ada di file', '$a', Icons.help_rounded,
                const [Color(0xFFF2994A), Color(0xFFF2C94C)]),
            _card('Ada di file, belum terdebet', '$b',
                Icons.warning_amber_rounded,
                const [Color(0xFFE5484D), Color(0xFFFF8A80)]),
          ],
        ),
        const SizedBox(height: 16),
        Panel(
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text('Periode: 05 Des 2026 • File dari mitra (contoh)',
                  style: TextStyle(color: kMuted, fontSize: 14)),
              ElevatedButton.icon(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Demo: unggah file belum aktif'))),
                style: ElevatedButton.styleFrom(
                    backgroundColor: kGreen, foregroundColor: Colors.white),
                icon: const Icon(Icons.upload_file),
                label: const Text('Unggah file settlement'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (_items.isEmpty)
          const Panel(
              child: Text('Semua selisih sudah ditangani.',
                  style: TextStyle(color: kMuted))),
        for (final d in _items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Panel(
              child: Wrap(
                spacing: 16,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d.ref,
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: kInk)),
                        const SizedBox(height: 2),
                        Text(
                            d.kind == 0
                                ? 'Terdebet, tidak ada di file mitra'
                                : 'Ada di file mitra, belum terdebet',
                            style: const TextStyle(
                                fontSize: 13, color: kMuted)),
                      ],
                    ),
                  ),
                  Text(rp(d.amount),
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: kInk)),
                  StatusChip(d.kind == 0 ? 'Perlu reversal' : 'Perlu telusur',
                      d.kind == 0 ? kOrange : kRose),
                  OutlinedButton(
                    onPressed: () => _act(d),
                    child: Text(d.kind == 0 ? 'Ajukan reversal' : 'Telusuri'),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
