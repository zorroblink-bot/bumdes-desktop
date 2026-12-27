import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/kwitansi_item.dart';
import '../services/pdf_service.dart';

class KwitansiScreen extends StatefulWidget {
  const KwitansiScreen({super.key});

  @override
  State<KwitansiScreen> createState() => _KwitansiScreenState();
}

class _KwitansiScreenState extends State<KwitansiScreen> {
  final _rupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  final List<KwitansiItem> _items = [
    const KwitansiItem(no: 1, nama: 'ATK Kantor', keterangan: 'ATK', nilai: 2, tarif: 25000),
  ];

  void _addItem() {
    final namaCtrl = TextEditingController();
    final ketCtrl = TextEditingController(text: 'ATK');
    final nilaiCtrl = TextEditingController(text: '1');
    final tarifCtrl = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Baris Kwitansi'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: namaCtrl, decoration: const InputDecoration(labelText: 'Nama')),
              TextField(controller: ketCtrl, decoration: const InputDecoration(labelText: 'Keterangan (preset/custom)')),
              TextField(
                controller: nilaiCtrl,
                decoration: const InputDecoration(labelText: 'Nilai'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: tarifCtrl,
                decoration: const InputDecoration(labelText: 'Tarif'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              setState(() {
                _items.add(
                  KwitansiItem(
                    no: _items.length + 1,
                    nama: namaCtrl.text.trim(),
                    keterangan: ketCtrl.text.trim(),
                    nilai: double.tryParse(nilaiCtrl.text) ?? 0,
                    tarif: double.tryParse(tarifCtrl.text) ?? 0,
                  ),
                );
              });
              Navigator.pop(ctx);
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sumNilai = _items.fold<double>(0, (s, i) => s + i.nilai);
    final sumJumlah = _items.fold<double>(0, (s, i) => s + i.jumlah);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Text('Kwitansi Kolektif', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: () => PdfService.printKwitansiKolektif(_items),
                icon: const Icon(Icons.print),
                label: const Text('Cetak PDF'),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: _addItem,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Baris'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: SingleChildScrollView(
              child: DataTable(
                columnSpacing: 24,
                columns: const [
                  DataColumn(label: SizedBox(width: 48, child: Text('No'))),
                  DataColumn(label: Text('Nama')),
                  DataColumn(label: Text('Keterangan')),
                  DataColumn(label: Text('Nilai'), numeric: true),
                  DataColumn(label: Text('Tarif'), numeric: true),
                  DataColumn(label: Text('Jumlah'), numeric: true),
                ],
                rows: [
                  ..._items.map(
                    (i) => DataRow(cells: [
                      DataCell(SizedBox(width: 48, child: Text(i.no.toString()))),
                      DataCell(Text(i.nama)),
                      DataCell(Text(i.keterangan)),
                      DataCell(Text(i.nilai.toStringAsFixed(0))),
                      DataCell(Text(_rupiah.format(i.tarif))),
                      DataCell(Text(_rupiah.format(i.jumlah))),
                    ]),
                  ),
                  DataRow(
                    cells: [
                      const DataCell(Text('')),
                      const DataCell(Text('')),
                      const DataCell(Text('SUM', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataCell(Text(sumNilai.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold))),
                      const DataCell(Text('')),
                      DataCell(Text(_rupiah.format(sumJumlah), style: const TextStyle(fontWeight: FontWeight.bold))),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
