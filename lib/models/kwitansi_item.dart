class KwitansiItem {
  final int no;
  final String nama;
  final String keterangan;
  final double nilai;
  final double tarif;

  const KwitansiItem({
    required this.no,
    required this.nama,
    required this.keterangan,
    required this.nilai,
    required this.tarif,
  });

  double get jumlah => nilai * tarif;

  Map<String, dynamic> toJson() => {
        'no': no,
        'nama': nama,
        'keterangan': keterangan,
        'nilai': nilai,
        'tarif': tarif,
      };

  factory KwitansiItem.fromJson(Map<String, dynamic> json) => KwitansiItem(
        no: (json['no'] as num?)?.toInt() ?? 1,
        nama: (json['nama'] ?? '').toString(),
        keterangan: (json['keterangan'] ?? '').toString(),
        nilai: (json['nilai'] as num?)?.toDouble() ?? 0,
        tarif: (json['tarif'] as num?)?.toDouble() ?? 0,
      );
}
