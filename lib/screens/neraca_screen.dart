import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/db_service.dart';

class NeracaScreen extends StatefulWidget {
  const NeracaScreen({super.key});

  @override
  State<NeracaScreen> createState() => _NeracaScreenState();
}

class _NeracaScreenState extends State<NeracaScreen> {
  final _rupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  double _kas = 0;
  double _asetLainnya = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final entries = await DbService.instance.getEntries();
    double kas = 0;
    double asetLain = 0;
    for (final e in entries) {
      if (e.isAsetLainnya) {
        asetLain += e.debit - e.kredit;
      } else {
        kas += e.debit - e.kredit;
      }
    }
    if (mounted) {
      setState(() {
        _kas = kas;
        _asetLainnya = asetLain;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalAset = _kas + _asetLainnya;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Neraca Ringkas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: const Text('Kas / Bank'),
              trailing: Text(_rupiah.format(_kas), style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Aset Lainnya'),
              trailing: Text(_rupiah.format(_asetLainnya), style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const Divider(),
          Card(
            color: const Color(0xFFE8F5E9),
            child: ListTile(
              title: const Text('Total Aset', style: TextStyle(fontWeight: FontWeight.bold)),
              trailing: Text(_rupiah.format(totalAset), style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
