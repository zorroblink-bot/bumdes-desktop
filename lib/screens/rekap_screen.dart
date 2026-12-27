import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/journal_entry.dart';
import '../services/db_service.dart';
import '../services/pdf_service.dart';

class RekapScreen extends StatefulWidget {
  const RekapScreen({super.key});

  @override
  State<RekapScreen> createState() => _RekapScreenState();
}

class _RekapScreenState extends State<RekapScreen> {
  final _rupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  List<JournalEntry> _entries = [];
  String _selectedUnit = 'Semua';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final rows = await DbService.instance.getEntries(unit: _selectedUnit);
    if (mounted) setState(() => _entries = rows);
  }

  Future<void> _showAddDialog() async {
    final ketCtrl = TextEditingController();
    final debitCtrl = TextEditingController(text: '0');
    final kreditCtrl = TextEditingController(text: '0');
    String kode = 'BKK';
    String unit = 'Pusat';

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Jurnal'),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: kode,
                decoration: const InputDecoration(labelText: 'Kode Bukti'),
                items: const [
                  DropdownMenuItem(value: 'BKM', child: Text('BKM (Kas Masuk)')),
                  DropdownMenuItem(value: 'BKK', child: Text('BKK (Kas Keluar)')),
                  DropdownMenuItem(value: 'BM', child: Text('BM (Non-Kas)')),
                ],
                onChanged: (v) => kode = v ?? 'BKK',
              ),
              DropdownButtonFormField<String>(
                initialValue: unit,
                decoration: const InputDecoration(labelText: 'Unit'),
                items: const [
                  DropdownMenuItem(value: 'Pusat', child: Text('Pusat')),
                  DropdownMenuItem(value: 'Pengelolaan Sampah', child: Text('Pengelolaan Sampah')),
                  DropdownMenuItem(value: 'Ketahanan Pangan', child: Text('Ketahanan Pangan')),
                ],
                onChanged: (v) => unit = v ?? 'Pusat',
              ),
              TextField(
                controller: ketCtrl,
                decoration: const InputDecoration(labelText: 'Keterangan'),
              ),
              TextField(
                controller: debitCtrl,
                decoration: const InputDecoration(labelText: 'Debit'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: kreditCtrl,
                decoration: const InputDecoration(labelText: 'Kredit'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
              await DbService.instance.insertEntry(
                JournalEntry(
                  tanggal: today,
                  kodeBukti: kode,
                  unit: unit,
                  keterangan: ketCtrl.text.trim().isEmpty ? '-' : ketCtrl.text.trim(),
                  debit: double.tryParse(debitCtrl.text) ?? 0,
                  kredit: double.tryParse(kreditCtrl.text) ?? 0,
                ),
              );
              if (ctx.mounted) Navigator.pop(ctx);
              await _load();
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalDebit = _entries.fold<double>(0, (s, e) => s + e.debit);
    final totalKredit = _entries.fold<double>(0, (s, e) => s + e.kredit);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Text('Rekap Jurnal', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Spacer(),
              DropdownButton<String>(
                value: _selectedUnit,
                items: const [
                  DropdownMenuItem(value: 'Semua', child: Text('Semua Unit')),
                  DropdownMenuItem(value: 'Pusat', child: Text('Pusat')),
                  DropdownMenuItem(value: 'Pengelolaan Sampah', child: Text('Pengelolaan Sampah')),
                  DropdownMenuItem(value: 'Ketahanan Pangan', child: Text('Ketahanan Pangan')),
                ],
                onChanged: (v) async {
                  _selectedUnit = v ?? 'Semua';
                  await _load();
                },
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () => PdfService.printRekap(_entries, _selectedUnit),
                icon: const Icon(Icons.print),
                label: const Text('Cetak PDF'),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: _showAddDialog,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Jurnal'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: SingleChildScrollView(
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Tanggal')),
                  DataColumn(label: Text('Bukti')),
                  DataColumn(label: Text('Unit')),
                  DataColumn(label: Text('Keterangan')),
                  DataColumn(label: Text('Debit'), numeric: true),
                  DataColumn(label: Text('Kredit'), numeric: true),
                ],
                rows: [
                  ..._entries.map(
                    (e) => DataRow(cells: [
                      DataCell(Text(e.tanggal)),
                      DataCell(Text(e.kodeBukti)),
                      DataCell(Text(e.unit)),
                      DataCell(Text(e.keterangan)),
                      DataCell(Text(_rupiah.format(e.debit))),
                      DataCell(Text(_rupiah.format(e.kredit))),
                    ]),
                  ),
                  DataRow(
                    cells: [
                      const DataCell(Text('')),
                      const DataCell(Text('')),
                      const DataCell(Text('')),
                      const DataCell(Text('TOTAL', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataCell(Text(_rupiah.format(totalDebit), style: const TextStyle(fontWeight: FontWeight.bold))),
                      DataCell(Text(_rupiah.format(totalKredit), style: const TextStyle(fontWeight: FontWeight.bold))),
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
