import 'package:cloud_firestore/cloud_firestore.dart';

class Useritem {
  final String id;
  final String name;
  final String email;
  final String role;

  Useritem({
    required this.id,
    required this.name,
    required this.role,
    required this.email,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    "email": email,
    'role': role,
  };
  factory Useritem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Useritem(
      id: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      role: data['role'] ?? '',
    );
  }
}
