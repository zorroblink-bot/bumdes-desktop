class SignatoryConfig {
  final String unit;
  final String jabatanKiri;
  final String namaKiri;
  final String jabatanKanan;
  final String namaKanan;
  final String? jabatanTengah;
  final String? namaTengah;

  const SignatoryConfig({
    required this.unit,
    required this.jabatanKiri,
    required this.namaKiri,
    required this.jabatanKanan,
    required this.namaKanan,
    this.jabatanTengah,
    this.namaTengah,
  });

  Map<String, dynamic> toMap() => {
        'unit': unit,
        'jabatan_kiri': jabatanKiri,
        'nama_kiri': namaKiri,
        'jabatan_kanan': jabatanKanan,
        'nama_kanan': namaKanan,
        'jabatan_tengah': jabatanTengah,
        'nama_tengah': namaTengah,
      };

  factory SignatoryConfig.fromMap(Map<String, dynamic> map) => SignatoryConfig(
        unit: map['unit'] as String,
        jabatanKiri: map['jabatan_kiri'] as String,
        namaKiri: map['nama_kiri'] as String,
        jabatanKanan: map['jabatan_kanan'] as String,
        namaKanan: map['nama_kanan'] as String,
        jabatanTengah: map['jabatan_tengah'] as String?,
        namaTengah: map['nama_tengah'] as String?,
      );
}
