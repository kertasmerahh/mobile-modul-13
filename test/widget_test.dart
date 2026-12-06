import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modul_13/controller.dart';
import 'package:modul_13/main.dart';

class FakeController extends Controller {
  final List<UserModel> _items = [];
  final StreamController<List<UserModel>> _streamController =
      StreamController<List<UserModel>>.broadcast();

  @override
  // ignore: non_constant_identifier_names
  Stream<List<UserModel>> StreamUsers() async* {
    yield List.unmodifiable(_items);
    yield* _streamController.stream;
  }

  @override
  Future<void> createUsers(String name, String description) async {
    _items.add(
      UserModel(
        id: '${_items.length + 1}',
        name: name,
        description: description,
        createdAt: DateTime.now().toIso8601String(),
      ),
    );
    _streamController.add(List.unmodifiable(_items));
  }

  void dispose() {
    _streamController.close();
  }
}

void main() {
  late FakeController controller;

  setUp(() {
    controller = FakeController();
  });

  tearDown(() {
    controller.dispose();
  });

  testWidgets(
      'Menampilkan empty state, validasi input kosong, lalu menambah dan membaca data user secara real-time',
      (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(controller: controller));
    await tester.pumpAndSettle();

    // Verifikasi AppBar dan empty state
    expect(find.text('Modul 13 - Firebase'), findsOneWidget);
    expect(find.text('Belum ada data 😴'), findsOneWidget);

    // Buka modal bottom sheet tambah user
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('Tambah User Baru'), findsOneWidget);

    // Uji validasi input kosong
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Name dan Description tidak boleh kosong'), findsOneWidget);
    expect(find.text('Tambah User Baru'), findsOneWidget);

    // Isi Name dan Description lalu simpan
    await tester.enterText(find.byType(TextField).at(0), 'name 1');
    await tester.enterText(find.byType(TextField).at(1), 'desc 1');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // Pastikan sheet tertutup dan StreamBuilder menampilkan data baru secara real-time
    expect(find.text('Tambah User Baru'), findsNothing);
    expect(find.text('name 1'), findsOneWidget);
    expect(find.text('desc 1'), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
  });
}
