import 'package:flutter/material.dart';
import 'theme.dart';

class _Customer {
  final String name;
  final String acc;
  final String phone;
  bool blocked;
  _Customer(this.name, this.acc, this.phone, this.blocked);
}

class CustomersPage extends StatefulWidget {
  const CustomersPage({super.key});

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  final _all = <_Customer>[
    _Customer('Siti Rahma', '1234 5678 90', '0812 3456 7890', false),
    _Customer('Budi Santoso', '2234 1100 45', '0813 2200 1144', false),
    _Customer('Ahmad Fauzi', '3345 8899 12', '0857 1122 3344', true),
    _Customer('Dewi Lestari', '4456 2211 78', '0878 9900 1122', false),
    _Customer('Rizky Pratama', '5567 3322 09', '0811 2233 4455', false),
    _Customer('Nur Aisyah', '6678 4433 56', '0822 3344 5566', true),
  ];
  String _q = '';
  int _f = 0;

  void _detail(_Customer c) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(c.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('No. rekening: ${c.acc}'),
            const SizedBox(height: 6),
            Text('No. HP: ${c.phone}'),
            const SizedBox(height: 6),
            Text('Status: ${c.blocked ? 'Diblokir' : 'Aktif'}'),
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
    final list = _all.where((c) {
      final m = c.name.toLowerCase().contains(_q.toLowerCase()) ||
          c.acc.contains(_q);
      final s = _f == 0 || (_f == 1 && !c.blocked) || (_f == 2 && c.blocked);
      return m && s;
    }).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Nasabah', subtitle: 'Daftar nasabah (data contoh)'),
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                                    ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 280),
                    child: TextField(
                      onChanged: (v) => setState(() => _q = v),
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Cari nama atau rekening',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  for (var i = 0; i < 3; i++)
                    ChoiceChip(
                      label: Text(const ['Semua', 'Aktif', 'Diblokir'][i]),
                      selected: _f == i,
                      selectedColor: const Color(0xFFDFF1E8),
                      onSelected: (_) => setState(() => _f = i),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Nama')),
                    DataColumn(label: Text('No. rekening')),
                    DataColumn(label: Text('No. HP')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('Aksi')),
                  ],
                  rows: [
                    for (final c in list)
                      DataRow(cells: [
                        DataCell(Text(c.name), onTap: () => _detail(c)),
                        DataCell(Text(c.acc)),
                        DataCell(Text(c.phone)),
                        DataCell(StatusChip(c.blocked ? 'Diblokir' : 'Aktif',
                            c.blocked ? Colors.red : kGreen)),
                        DataCell(TextButton(
                          onPressed: () =>
                              setState(() => c.blocked = !c.blocked),
                          child: Text(c.blocked ? 'Buka blokir' : 'Blokir'),
                        )),
                      ]),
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
