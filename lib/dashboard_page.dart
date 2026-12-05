import 'package:flutter/material.dart';
import 'theme.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

    Widget _stat(IconData icon, String label, String value) => ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 220, maxWidth: 320),
        child: Panel(
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFDFF1E8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: kGreen),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: const TextStyle(fontSize: 13, color: kMuted)),
                    const SizedBox(height: 2),
                    Text(value,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: kInk)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    const days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
    const vals = [62, 71, 58, 80, 95, 48, 40];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Dashboard', subtitle: 'Ringkasan hari ini (data contoh)'),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _stat(Icons.people_outline, 'Total nasabah', '12.480'),
            _stat(Icons.swap_horiz, 'Transaksi hari ini', '3.215'),
            _stat(Icons.payments_outlined, 'Nilai transaksi', 'Rp1,24 M'),
            _stat(Icons.support_agent, 'Keluhan terbuka', '7'),
            _stat(Icons.verified_user_outlined, 'Antrean eKYC', '4'),
          ],
        ),
        const SizedBox(height: 24),
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Transaksi 7 hari terakhir',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700, color: kInk)),
              const SizedBox(height: 16),
              SizedBox(
                height: 170,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < days.length; i++)
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: vals[i] * 1.3,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: kGreen,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(days[i],
                                style: const TextStyle(
                                    fontSize: 12, color: kMuted)),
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
