import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String description;
  final String createdAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
  });

  factory UserModel.fromFirestore(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    final rawCreatedAt = data['createdAt'];
    final createdAt = rawCreatedAt is Timestamp
        ? rawCreatedAt.toDate().toIso8601String()
        : rawCreatedAt?.toString() ?? '';

    return UserModel(
      id: doc.id,
      name: data['name']?.toString() ?? '',
      description: data['description']?.toString() ?? '',
      createdAt: createdAt,
    );
  }
}

class Controller {
  final FirebaseFirestore? _firestore;

  Controller({this._firestore});

  FirebaseFirestore get _db => _firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _db.collection('users');

  /// Mengambil semua data users secara real-time dari Firestore (READ)
  // ignore: non_constant_identifier_names
  Stream<List<UserModel>> StreamUsers() {
    return _usersCollection
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map(UserModel.fromFirestore).toList(),
        );
  }

  /// Menambahkan data user baru ke dalam koleksi Firestore (CREATE)
  Future<void> createUsers(String name, String description) async {
    await _usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
