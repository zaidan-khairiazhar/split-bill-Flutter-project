import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:split_bill_project/models/pengeluaran.dart';
import 'package:split_bill_project/providers/patungan_provider.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('anggota kosong atau sama ditolak', () {
    final p = PatunganProvider()..tambahPatungan('Makan');
    final id = p.daftar.first.id;
    expect(p.tambahAnggota(id, 'Budi'), true);
    expect(p.tambahAnggota(id, ' budi '), false);
    expect(p.tambahAnggota(id, '  '), false);
  });

  test('anggota terkunci setelah ada pengeluaran', () {
    final p = PatunganProvider()..tambahPatungan('Makan');
    final id = p.daftar.first.id;
    p.tambahAnggota(id, 'Budi');
    p.tambahPengeluaran(id, Pengeluaran('1', 'Nasi', 10000, 'Budi'));
    expect(p.tambahAnggota(id, 'Ani'), false);
  });
}
