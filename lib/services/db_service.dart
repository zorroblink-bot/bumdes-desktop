import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../models/journal_entry.dart';
import '../models/signatory_config.dart';

class DbService {
  DbService._();
  static final DbService instance = DbService._();

  Database? _db;

  Future<void> init() async {
    if (_db != null) return;
    final dir = await getApplicationSupportDirectory();
    final dbPath = p.join(dir.path, 'bumdes_pundung_wangi.db');
    _db = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE journal_entries (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            tanggal TEXT NOT NULL,
            kode_bukti TEXT NOT NULL,
            unit TEXT NOT NULL,
            keterangan TEXT NOT NULL,
            debit REAL NOT NULL DEFAULT 0,
            kredit REAL NOT NULL DEFAULT 0,
            is_aset_lainnya INTEGER NOT NULL DEFAULT 0
          )
        ''');

        await db.execute('''
          CREATE TABLE signatories (
            unit TEXT PRIMARY KEY,
            jabatan_kiri TEXT NOT NULL,
            nama_kiri TEXT NOT NULL,
            jabatan_kanan TEXT NOT NULL,
            nama_kanan TEXT NOT NULL,
            jabatan_tengah TEXT,
            nama_tengah TEXT
          )
        ''');

        await db.insert('signatories', {
          'unit': 'Pusat',
          'jabatan_kiri': 'Direktur BUMDes',
          'nama_kiri': 'Bambang Sutrisno',
          'jabatan_kanan': 'Bendahara BUMDes',
          'nama_kanan': 'Agus Priyono',
          'jabatan_tengah': null,
          'nama_tengah': null,
        });
        await db.insert('signatories', {
          'unit': 'Pengelolaan Sampah',
          'jabatan_kiri': 'Kepala Unit Sampah',
          'nama_kiri': 'Ahmad Imam Azhari',
          'jabatan_kanan': 'Bendahara BUMDes',
          'nama_kanan': 'Agus Priyono',
          'jabatan_tengah': 'Direktur BUMDes',
          'nama_tengah': 'Bambang Sutrisno',
        });
      },
    );
  }

  Database get db {
    final database = _db;
    if (database == null) {
      throw StateError('Database belum diinisialisasi.');
    }
    return database;
  }

  Future<List<JournalEntry>> getEntries({String? unit}) async {
    final rows = await db.query(
      'journal_entries',
      where: (unit != null && unit != 'Semua') ? 'unit = ?' : null,
      whereArgs: (unit != null && unit != 'Semua') ? [unit] : null,
      orderBy: 'tanggal ASC, id ASC',
    );
    return rows.map(JournalEntry.fromMap).toList();
  }

  Future<int> insertEntry(JournalEntry entry) async {
    final map = entry.toMap()..remove('id');
    return db.insert('journal_entries', map);
  }

  Future<void> deleteEntry(int id) async {
    await db.delete('journal_entries', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> replaceAllEntries(List<JournalEntry> entries) async {
    await db.transaction((txn) async {
      await txn.delete('journal_entries');
      for (final e in entries) {
        final map = e.toMap()..remove('id');
        await txn.insert('journal_entries', map);
      }
    });
  }

  Future<SignatoryConfig?> getSignatory(String unit) async {
    final rows = await db.query(
      'signatories',
      where: 'unit = ?',
      whereArgs: [unit],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return SignatoryConfig.fromMap(rows.first);
  }
}
