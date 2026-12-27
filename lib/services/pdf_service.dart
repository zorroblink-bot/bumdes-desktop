import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/journal_entry.dart';
import '../models/kwitansi_item.dart';

class PdfService {
  static final _rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static Future<void> printRekap(List<JournalEntry> entries, String unit) async {
    final doc = pw.Document();
    final totalDebit = entries.fold<double>(0, (s, e) => s + e.debit);
    final totalKredit = entries.fold<double>(0, (s, e) => s + e.kredit);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Text(
            'REKAP JURNAL - BUMDes Pundung Wangi',
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
          pw.Text('Unit: $unit'),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: ['Tanggal', 'Bukti', 'Unit', 'Keterangan', 'Debit', 'Kredit'],
            data: [
              ...entries.map((e) => [
                    e.tanggal,
                    e.kodeBukti,
                    e.unit,
                    e.keterangan,
                    _rupiah.format(e.debit),
                    _rupiah.format(e.kredit),
                  ]),
              [
                '',
                '',
                '',
                'TOTAL',
                _rupiah.format(totalDebit),
                _rupiah.format(totalKredit),
              ],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => doc.save());
  }

  static Future<void> printKwitansiKolektif(List<KwitansiItem> items) async {
    final doc = pw.Document();
    final sumNilai = items.fold<double>(0, (s, i) => s + i.nilai);
    final sumJumlah = items.fold<double>(0, (s, i) => s + i.jumlah);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Text(
            'KWITANSI KOLEKTIF - BUMDes Pundung Wangi',
            style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            columnWidths: {
              0: const pw.FixedColumnWidth(42),
              1: const pw.FlexColumnWidth(2),
              2: const pw.FlexColumnWidth(2),
              3: const pw.FlexColumnWidth(1),
              4: const pw.FlexColumnWidth(1.5),
              5: const pw.FlexColumnWidth(1.7),
            },
            headers: ['No', 'Nama', 'Keterangan', 'Nilai', 'Tarif', 'Jumlah'],
            data: [
              ...items.map((i) => [
                    i.no.toString(),
                    i.nama,
                    i.keterangan,
                    i.nilai.toStringAsFixed(0),
                    _rupiah.format(i.tarif),
                    _rupiah.format(i.jumlah),
                  ]),
              [
                '',
                '',
                'SUM',
                sumNilai.toStringAsFixed(0),
                '',
                _rupiah.format(sumJumlah),
              ],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => doc.save());
  }
}
