class JournalEntry {
  final int? id;
  final String tanggal; // YYYY-MM-DD
  final String kodeBukti; // BKK, BKM, BM
  final String unit;
  final String keterangan;
  final double debit;
  final double kredit;
  final bool isAsetLainnya;

  const JournalEntry({
    this.id,
    required this.tanggal,
    required this.kodeBukti,
    required this.unit,
    required this.keterangan,
    this.debit = 0,
    this.kredit = 0,
    this.isAsetLainnya = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'tanggal': tanggal,
        'kode_bukti': kodeBukti,
        'unit': unit,
        'keterangan': keterangan,
        'debit': debit,
        'kredit': kredit,
        'is_aset_lainnya': isAsetLainnya ? 1 : 0,
      };

  factory JournalEntry.fromMap(Map<String, dynamic> map) => JournalEntry(
        id: map['id'] as int?,
        tanggal: map['tanggal'] as String,
        kodeBukti: map['kode_bukti'] as String,
        unit: map['unit'] as String,
        keterangan: map['keterangan'] as String,
        debit: (map['debit'] as num?)?.toDouble() ?? 0,
        kredit: (map['kredit'] as num?)?.toDouble() ?? 0,
        isAsetLainnya: (map['is_aset_lainnya'] as int?) == 1,
      );

  Map<String, dynamic> toJson() => {
        'tanggal': tanggal,
        'kode_bukti': kodeBukti,
        'unit': unit,
        'keterangan': keterangan,
        'debit': debit,
        'kredit': kredit,
        'is_aset_lainnya': isAsetLainnya,
      };

  factory JournalEntry.fromJson(Map<String, dynamic> json) => JournalEntry(
        tanggal: (json['tanggal'] ?? '').toString(),
        kodeBukti: (json['kode_bukti'] ?? 'BM').toString(),
        unit: (json['unit'] ?? 'Pusat').toString(),
        keterangan: (json['keterangan'] ?? '').toString(),
        debit: (json['debit'] as num?)?.toDouble() ?? 0,
        kredit: (json['kredit'] as num?)?.toDouble() ?? 0,
        isAsetLainnya: json['is_aset_lainnya'] == true,
      );
}
