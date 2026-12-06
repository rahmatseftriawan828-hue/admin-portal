import 'package:flutter/material.dart';
import 'theme.dart';
import 'login_screen.dart';
import 'dashboard_page.dart';
import 'customers_page.dart';
import 'ekyc_queue_page.dart';
import 'transactions_page.dart';
import 'recon_page.dart';
import 'complaints_page.dart';
import 'content_page.dart';
import 'settings_page.dart';
import 'audit_page.dart';

class _Item {
  final IconData icon;
  final String label;
  final Color color;
  const _Item(this.icon, this.label, this.color);
}

const _items = [
  _Item(Icons.dashboard_rounded, 'Dashboard', Color(0xFF2DD4BF)),
  _Item(Icons.people_alt_rounded, 'Nasabah', Color(0xFF60A5FA)),
  _Item(Icons.verified_user_rounded, 'Antrean eKYC', Color(0xFFFB7185)),
  _Item(Icons.swap_horiz_rounded, 'Transaksi', Color(0xFFA78BFA)),
  _Item(Icons.account_balance_rounded, 'Rekonsiliasi QRIS', Color(0xFFFBBF24)),
  _Item(Icons.support_agent_rounded, 'Keluhan', Color(0xFFFB923C)),
  _Item(Icons.campaign_rounded, 'Notifikasi dan Konten', Color(0xFFF472B6)),
  _Item(Icons.settings_rounded, 'Pengaturan', Color(0xFF38BDF8)),
  _Item(Icons.history_rounded, 'Log Audit', Color(0xFF94A3B8)),
];

class AdminShell extends StatefulWidget {
  final String role;
  final String user;
  const AdminShell({super.key, required this.role, required this.user});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _i = 0;

  Widget _page(int i) {
    switch (i) {
      case 0:
        return const DashboardPage();
      case 1:
        return const CustomersPage();
      case 2:
        return const EkycQueuePage();
      case 3:
        return const TransactionsPage();
      case 4:
        return const ReconPage();
      case 5:
        return const ComplaintsPage();
      case 6:
        return const ContentPage();
      case 7:
        return const SettingsPage();
      default:
        return const AuditPage();
    }
  }

  Widget _tile(int n, bool inDrawer) {
    final sel = _i == n;
    final it = _items[n];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: sel ? const Color(0x26FFFFFF) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            setState(() => _i = n);
            if (inDrawer) Navigator.of(context).pop();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: it.color.withAlpha(sel ? 70 : 40),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(it.icon, color: it.color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(it.label,
                      style: TextStyle(
                          color: sel ? Colors.white : Colors.white70,
                          fontWeight: sel ? FontWeight.w700 : FontWeight.w500)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sidebar({bool inDrawer = false}) {
    return Container(
      width: inDrawer ? null : 260,
      color: const Color(0xFF06402F),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.account_balance, color: kGold),
                  SizedBox(width: 10),
                  Text('MBIslamic',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  for (var n = 0; n < _items.length; n++) _tile(n, inDrawer),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.white70),
              title: const Text('Keluar',
                  style: TextStyle(color: Colors.white70)),
              onTap: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const LoginScreen())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar() => Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        color: Colors.white,
        child: Row(
          children: [
            Text(_items[_i].label,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700, color: kInk)),
            const Spacer(),
            Text(widget.user, style: const TextStyle(color: kMuted)),
            const SizedBox(width: 12),
            StatusChip(widget.role, kGreen),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width >= 900;
    return Scaffold(
      drawer: wide ? null : Drawer(child: _sidebar(inDrawer: true)),
      appBar: wide
          ? null
          : AppBar(
              title: Text(_items[_i].label),
              backgroundColor: Colors.white,
            ),
      body: Row(
        children: [
          if (wide) _sidebar(),
          Expanded(
            child: Column(
              children: [
                if (wide) _topBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(wide ? 24 : 16),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1400),
                        child: _page(_i),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
