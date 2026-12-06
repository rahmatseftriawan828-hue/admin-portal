import 'package:flutter/material.dart';
import 'theme.dart';
import 'charts.dart';

class _Stat {
  final IconData icon;
  final String label;
  final String value;
  final String trend;
  final List<double> spark;
  final List<Color> colors;
  const _Stat(
      this.icon, this.label, this.value, this.trend, this.spark, this.colors);
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget _statCard(_Stat s, double width) {
    return SizedBox(
      width: width,
      child: GradientCard(
        colors: s.colors,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(50),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(s.icon, color: Colors.white),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(45),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(s.trend,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(s.label,
                style: TextStyle(
                    color: Colors.white.withAlpha(210), fontSize: 13)),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(s.value,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 10),
            Sparkline(values: s.spark),
          ],
        ),
      ),
    );
  }

  Widget _head(String t, String sub) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w800, color: kInk)),
            const SizedBox(height: 2),
            Text(sub, style: const TextStyle(fontSize: 12, color: kMuted)),
          ],
        ),
      );

  Widget _split(bool wide, Widget a, Widget b) => wide
      ? Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: a),
            const SizedBox(width: 16),
            Expanded(flex: 2, child: b),
          ],
        )
      : Column(children: [a, const SizedBox(height: 16), b]);

  Widget _legend(Color c, String t, String v) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text('$t  $v',
              style: const TextStyle(fontSize: 12, color: kMuted)),
        ],
      );

  Widget _txn(IconData icon, Color c, String title, String sub, String amount,
      bool plus) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: c.withAlpha(38),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: c, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: kInk)),
                Text(sub,
                    style: const TextStyle(fontSize: 12, color: kMuted)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(amount,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: plus ? kGreen : kRose)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stats = <_Stat>[
      const _Stat(Icons.people_alt_rounded, 'Total nasabah', '12.480', '▲ 4,2%',
          [8, 9, 9, 10, 11, 12, 12.5], [Color(0xFF0B5D45), Color(0xFF1AA37A)]),
      const _Stat(Icons.swap_horiz_rounded, 'Transaksi hari ini', '3.215',
          '▲ 8,1%', [20, 24, 22, 30, 28, 33, 32],
          [Color(0xFF2F80ED), Color(0xFF56CCF2)]),
      const _Stat(Icons.payments_rounded, 'Nilai transaksi', 'Rp1,24 M',
          '▲ 5,6%', [5, 7, 6, 9, 8, 11, 12],
          [Color(0xFF8E5CF6), Color(0xFFC084FC)]),
      const _Stat(Icons.support_agent_rounded, 'Keluhan terbuka', '7', '▼ 12%',
          [12, 10, 11, 9, 8, 9, 7], [Color(0xFFF2994A), Color(0xFFF2C94C)]),
      const _Stat(Icons.verified_user_rounded, 'Antrean eKYC', '4', '▲ 2',
          [2, 3, 2, 4, 3, 5, 4], [Color(0xFFE5484D), Color(0xFFFF8A80)]),
    ];
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      final cols = w >= 1250 ? 5 : (w >= 900 ? 3 : (w >= 480 ? 2 : 1));
      const gap = 16.0;
      final cardW = (w - gap * (cols - 1)) / cols;
      final wide = w >= 900;

      final lineChart = Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _head('Transaksi 7 hari terakhir', 'Jumlah transaksi per hari'),
            const LineAreaChart(
              values: [62, 71, 58, 80, 95, 48, 40],
              labels: ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'],
              color: kPurple,
            ),
          ],
        ),
      );

      final donut = Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _head('Jenis transaksi', 'Komposisi hari ini'),
            const Center(
              child: DonutChart(
                slices: [
                  DonutSlice('Transfer', 42, kGreen),
                  DonutSlice('QRIS', 28, kBlue),
                  DonutSlice('Pembayaran', 18, kOrange),
                  DonutSlice('Top Up', 12, kPurple),
                ],
                center: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('3.215',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: kInk)),
                    Text('transaksi',
                        style: TextStyle(fontSize: 12, color: kMuted)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 14,
              runSpacing: 8,
              children: [
                _legend(kGreen, 'Transfer', '42%'),
                _legend(kBlue, 'QRIS', '28%'),
                _legend(kOrange, 'Pembayaran', '18%'),
                _legend(kPurple, 'Top Up', '12%'),
              ],
            ),
          ],
        ),
      );

      final bars = Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _head('Aktivitas per jam', 'Jumlah transaksi per jam (hari ini)'),
            const ColorBars(
              values: [12, 25, 48, 62, 40, 55, 30],
              labels: ['06', '08', '10', '12', '14', '16', '18'],
              colors: [kGreen, kTeal, kBlue, kPurple, kOrange, kGold, kRose],
            ),
          ],
        ),
      );

      final recent = Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _head('Transaksi terbaru', 'Data contoh'),
            _txn(Icons.swap_horiz_rounded, kGreen, 'Transfer ke Budi Santoso',
                '06 Des, 09.12', '- Rp500.000', false),
            _txn(Icons.qr_code_scanner_rounded, kBlue, 'QRIS Warung Sejahtera',
                '06 Des, 08.47', '- Rp25.000', false),
            _txn(Icons.call_received_rounded, kTeal, 'Transfer masuk',
                '06 Des, 08.30', '+ Rp1.000.000', true),
            _txn(Icons.bolt_rounded, kOrange, 'Listrik PLN',
                '05 Des, 19.05', '- Rp350.000', false),
            _txn(Icons.account_balance_wallet_rounded, kPurple, 'Top Up DANA',
                '05 Des, 16.22', '- Rp100.000', false),
          ],
        ),
      );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageTitle('Dashboard',
              subtitle: 'Ringkasan hari ini (data contoh)'),
          Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [for (final s in stats) _statCard(s, cardW)],
          ),
          const SizedBox(height: 16),
          _split(wide, lineChart, donut),
          const SizedBox(height: 16),
          _split(wide, bars, recent),
        ],
      );
    });
  }
}
