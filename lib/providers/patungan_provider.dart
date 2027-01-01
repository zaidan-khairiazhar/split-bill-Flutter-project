import 'package:flutter/foundation.dart';

import '../models/patungan.dart';
import '../models/pengeluaran.dart';

class PatunganProvider extends ChangeNotifier {
  final List<Patungan> _daftar = [];

  List<Patungan> get daftar => List.unmodifiable(_daftar);

  Patungan cari(String id) => _daftar.firstWhere((p) => p.id == id);

  // Diisi di langkah 2 (shared_preferences).
  Future<void> muat() async {}

  void tambahPatungan(String nama) {
    final bersih = nama.trim();
    if (bersih.isEmpty) return;
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    _daftar.add(Patungan(id, bersih, [], []));
    notifyListeners();
  }

  void hapusPatungan(String id) {
    _daftar.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  bool tambahAnggota(String patunganId, String nama) {
    final patungan = cari(patunganId);
    final bersih = nama.trim();
    final sudahAda = patungan.anggota
        .any((a) => a.toLowerCase() == bersih.toLowerCase());
    if (bersih.isEmpty || sudahAda || patungan.pengeluaran.isNotEmpty) {
      return false;
    }
    patungan.anggota.add(bersih);
    notifyListeners();
    return true;
  }

  void tambahPengeluaran(String patunganId, Pengeluaran pengeluaran) {
    cari(patunganId).pengeluaran.add(pengeluaran);
    notifyListeners();
  }

  void hapusPengeluaran(String patunganId, String pengeluaranId) {
    cari(patunganId).pengeluaran.removeWhere((p) => p.id == pengeluaranId);
    notifyListeners();
  }
}
