import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import '../models/journal_entry.dart';
import 'db_service.dart';

class BackupService {
  static Future<String?> exportJson() async {
    final entries = await DbService.instance.getEntries();
    final payload = {
      'schema_version': 1,
      'app': 'BUMDes Pundung Wangi Desktop',
      'exported_at': DateTime.now().toIso8601String(),
      'entries': entries.map((e) => e.toJson()).toList(),
    };

    final outputPath = await FilePicker.platform.saveFile(
      dialogTitle: 'Simpan Backup JSON',
      fileName: 'backup_bumdes_pundung_wangi.json',
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (outputPath == null) return null;

    final file = File(outputPath);
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(payload));
    return outputPath;
  }

  static Future<int?> importJson() async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Pilih File Backup JSON',
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null || result.files.single.path == null) return null;

    final raw = await File(result.files.single.path!).readAsString();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['entries'] as List<dynamic>? ?? [])
        .map((e) => JournalEntry.fromJson(e as Map<String, dynamic>))
        .toList();

    await DbService.instance.replaceAllEntries(list);
    return list.length;
  }
}
