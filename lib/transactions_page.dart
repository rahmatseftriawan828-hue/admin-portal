import 'package:flutter/material.dart';
import 'theme.dart';

class _Txn {
  final String ref;
  final String name;
  final String type;
  final int amount;
  final bool incoming;
  final String time;
  final String status;
  const _Txn(this.ref, this.name, this.type, this.amount, this.incoming,
      this.time, this.status);
}

const _all = <_Txn>[
  _Txn('TRX-0091', 'Transfer ke Budi Santoso', 'Transfer', 500000, false,
      '06 Des, 09.12', 'Berhasil'),
  _Txn('TRX-0090', 'QRIS Warung Sejahtera', 'QRIS', 25000, false,
      '06 Des, 08.47', 'Berhasil'),
  _Txn('TRX-0089', 'Transfer masuk dari Siti Rahma', 'Transfer', 1000000, true,
      '06 Des, 08.30', 'Berhasil'),
  _Txn('TRX-0088', 'Listrik PLN 5432 1100 987', 'Pembayaran', 350000, false,
      '05 Des, 19.05', 'Berhasil'),
  _Txn('TRX-0087', 'Top Up DANA 0812****7890', 'Top Up', 100000, false,
      '05 Des, 16.22', 'Pending'),
  _Txn('TRX-0086', 'QRIS Kopi Kenangan', 'QRIS', 42000, false, '05 Des, 12.10',
      'Gagal'),
  _Txn('TRX-0085', 'Pulsa 0857****3344', 'Pembayaran', 50000, false,
      '04 Des, 20.41', 'Berhasil'),
  _Txn('TRX-0084', 'Transfer ke Dewi Lestari', 'Transfer', 750000, false,
      '04 Des, 10.15', 'Berhasil'),
];

IconData _icon(String t) {
  switch (t) {
    case 'QRIS':
      return Icons.qr_code_scanner_rounded;
    case 'Pembayaran':
      return Icons.receipt_long_rounded;
    case 'Top Up':
      return Icons.account_balance_wallet_rounded;
    default:
      return Icons.swap_horiz_rounded;
  }
}

Color _color(String t) {
  switch (t) {
    case 'QRIS':
      return kBlue;
    case 'Pembayaran':
      return kOrange;
    case 'Top Up':
      return kPurple;
    default:
      return kGreen;
  }
}

Color _statusColor(String s) {
  switch (s) {
    case 'Pending':
      return kOrange;
    case 'Gagal':
      return kRose;
    default:
      return kGreen;
  }
}

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  String _type = 'Semua';
  String _q = '';

  void _detail(_Txn t) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.ref),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.name),
            const SizedBox(height: 8),
            Text('Jenis: ${t.type}'),
            const SizedBox(height: 4),
            Text('Nominal: ${rp(t.amount)}'),
            const SizedBox(height: 4),
            Text('Waktu: ${t.time}'),
            const SizedBox(height: 4),
            Text('Status: ${t.status}'),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Tutup')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _q.toLowerCase();
    final list = _all
        .where((t) =>
            (_type == 'Semua' || t.type == _type) &&
            (t.ref.toLowerCase().contains(q) ||
                t.name.toLowerCase().contains(q)))
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Transaksi',
            subtitle: 'Cari dan lihat detail per nomor referensi (data contoh)'),
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Cari nomor referensi atau nama',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final t in const [
                    'Semua',
                    'Transfer',
                    'QRIS',
                    'Pembayaran',
                    'Top Up'
                  ])
                    ChoiceChip(
                      label: Text(t),
                      selected: _type == t,
                      selectedColor: const Color(0xFFDFF1E8),
                      onSelected: (_) => setState(() => _type = t),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (list.isEmpty)
          const Panel(
              child: Text('Tidak ada transaksi.',
                  style: TextStyle(color: kMuted))),
        for (final t in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _detail(t),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: _color(t.type).withAlpha(38),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(_icon(t.type), color: _color(t.type)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: kInk)),
                            const SizedBox(height: 2),
                            Text('${t.ref} • ${t.time}',
                                style: const TextStyle(
                                    fontSize: 12, color: kMuted)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                              (t.incoming ? '+ ' : '- ') + rp(t.amount),
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: t.incoming ? kGreen : kInk)),
                          const SizedBox(height: 4),
                          StatusChip(t.status, _statusColor(t.status)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
