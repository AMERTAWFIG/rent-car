import 'package:cloud_firestore/cloud_firestore.dart';

class Branchesitem {
  final String id;
  final String name;
  final String address;

  Map<String, dynamic> toMap() => {'name': name, 'address': address, "id": id};

  Branchesitem({required this.id, required this.name, required this.address});

  factory Branchesitem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Branchesitem(
      id: doc.id,
      name: data['name'] ?? '',

      address: data['address'] ?? '',
    );
  }
}
