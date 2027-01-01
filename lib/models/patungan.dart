import 'pengeluaran.dart';

class Patungan {
  final String id;
  final String nama;
  final List<String> anggota;
  final List<Pengeluaran> pengeluaran;

  Patungan(this.id, this.nama, this.anggota, this.pengeluaran);

  Map<String, dynamic> toJson() => {
        'id': id,
        'nama': nama,
        'anggota': anggota,
        'pengeluaran': pengeluaran.map((p) => p.toJson()).toList(),
      };

  factory Patungan.fromJson(Map<String, dynamic> json) => Patungan(
        json['id'] as String,
        json['nama'] as String,
        List<String>.from(json['anggota'] as List),
        (json['pengeluaran'] as List)
            .map((p) => Pengeluaran.fromJson(p as Map<String, dynamic>))
            .toList(),
      );
}
