import 'package:flutter/material.dart';
import '../services/backup_service.dart';
import 'rekap_screen.dart';
import 'kwitansi_screen.dart';
import 'neraca_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  final _pages = const [
    RekapScreen(),
    KwitansiScreen(),
    NeracaScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BUMDes Pundung Wangi — Desktop'),
        actions: [
          TextButton.icon(
            onPressed: () async {
              final path = await BackupService.exportJson();
              if (path != null && mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Backup tersimpan: $path')),
                );
              }
            },
            icon: const Icon(Icons.download),
            label: const Text('Backup JSON'),
          ),
          TextButton.icon(
            onPressed: () async {
              final count = await BackupService.importJson();
              if (count != null && mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Berhasil restore $count baris')),
                );
                setState(() {});
              }
            },
            icon: const Icon(Icons.upload_file),
            label: const Text('Restore JSON'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (i) => setState(() => _selectedIndex = i),
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.receipt_long),
                label: Text('Rekap'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.list_alt),
                label: Text('Kwitansi'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.account_balance),
                label: Text('Neraca'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),
    );
  }
}
