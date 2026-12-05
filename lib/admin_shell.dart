import 'package:flutter/material.dart';
import 'theme.dart';
import 'login_screen.dart';
import 'dashboard_page.dart';
import 'customers_page.dart';
import 'ekyc_queue_page.dart';

class _Item {
  final IconData icon;
  final String label;
  const _Item(this.icon, this.label);
}

const _items = [
  _Item(Icons.dashboard_outlined, 'Dashboard'),
  _Item(Icons.people_outline, 'Nasabah'),
  _Item(Icons.verified_user_outlined, 'Antrean eKYC'),
  _Item(Icons.swap_horiz, 'Transaksi'),
  _Item(Icons.account_balance_outlined, 'Rekonsiliasi QRIS'),
  _Item(Icons.support_agent, 'Keluhan'),
  _Item(Icons.campaign_outlined, 'Notifikasi dan Konten'),
  _Item(Icons.settings_outlined, 'Pengaturan'),
  _Item(Icons.history, 'Log Audit'),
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
      default:
        return _Soon(_items[i].label);
    }
  }

  Widget _tile(int n, bool inDrawer) {
    final sel = _i == n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: sel ? const Color(0x22FFFFFF) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            setState(() => _i = n);
            if (inDrawer) Navigator.of(context).pop();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(_items[n].icon,
                    color: sel ? kGold : Colors.white70, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(_items[n].label,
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
      width: inDrawer ? null : 250,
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
            const SizedBox(height: 24),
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

class _Soon extends StatelessWidget {
  final String title;
  const _Soon(this.title);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageTitle(title),
        const Panel(
          child: Text('Segera hadir.',
              style: TextStyle(color: kMuted, fontSize: 15)),
        ),
      ],
    );
  }
}
