class Pengeluaran {
  final String id;
  final String keterangan;
  final int nominal;
  final String pembayar;

  Pengeluaran(this.id, this.keterangan, this.nominal, this.pembayar);

  Map<String, dynamic> toJson() => {
        'id': id,
        'keterangan': keterangan,
        'nominal': nominal,
        'pembayar': pembayar,
      };

  factory Pengeluaran.fromJson(Map<String, dynamic> json) => Pengeluaran(
        json['id'] as String,
        json['keterangan'] as String,
        json['nominal'] as int,
        json['pembayar'] as String,
      );
}
