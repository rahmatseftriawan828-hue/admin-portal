import 'package:flutter/material.dart';
import 'theme.dart';

const _logs = <List<String>>[
  ['07.45', 'admin01', 'Admin', 'Mengubah limit transaksi QRIS', 'Pengaturan'],
  ['07.30', 'operator01', 'Operator', 'Menyetujui eKYC Ahmad Fauzi', 'eKYC'],
  ['07.12', 'operator01', 'Operator', 'Memblokir akun Nur Aisyah', 'Nasabah'],
  ['06.58', 'kepatuhan01', 'Kepatuhan', 'Melihat laporan rekonsiliasi', 'QRIS'],
  ['06.40', 'admin01', 'Admin', 'Menambah FAQ baru', 'Konten'],
  ['06.20', 'operator01', 'Operator', 'Membalas keluhan KLH-0013', 'Keluhan'],
  ['06.05', 'admin01', 'Admin', 'Mengirim pengumuman ke semua nasabah', 'Konten'],
  ['05.50', 'operator01', 'Operator', 'Menolak eKYC Rizky Pratama', 'eKYC'],
];

Color _roleColor(String r) {
  switch (r) {
    case 'Operator':
      return kBlue;
    case 'Kepatuhan':
      return kPurple;
    default:
      return kGreen;
  }
}

class AuditPage extends StatefulWidget {
  const AuditPage({super.key});

  @override
  State<AuditPage> createState() => _AuditPageState();
}

class _AuditPageState extends State<AuditPage> {
  String _role = 'Semua';

  @override
  Widget build(BuildContext context) {
    final list =
        _logs.where((l) => _role == 'Semua' || l[2] == _role).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Log Audit',
            subtitle: 'Siapa mengubah apa dan kapan (data contoh)'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final r in const ['Semua', 'Admin', 'Operator', 'Kepatuhan'])
              ChoiceChip(
                label: Text(r),
                selected: _role == r,
                selectedColor: const Color(0xFFDFF1E8),
                onSelected: (_) => setState(() => _role = r),
              ),
          ],
        ),
        const SizedBox(height: 16),
        for (final l in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Panel(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    margin: const EdgeInsets.only(top: 5),
                    decoration: BoxDecoration(
                        color: _roleColor(l[2]), shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l[3],
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: kInk)),
                        const SizedBox(height: 4),
                        Text('${l[0]} • ${l[1]} • ${l[4]}',
                            style: const TextStyle(
                                fontSize: 12, color: kMuted)),
                      ],
                    ),
                  ),
                  StatusChip(l[2], _roleColor(l[2])),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
