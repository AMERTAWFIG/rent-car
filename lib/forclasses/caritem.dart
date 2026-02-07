import 'package:cloud_firestore/cloud_firestore.dart';

class carsitem {
  final String id;
  final String name;
  final String dececription;
  final String states;
  final String url;
  final String modle;
  final String size;
  final String branches;
  final double price;

  Map<String, dynamic> toMap() => {
    'url': url,
    "price": price,
    'name': name,
    "dececription": dececription,
    'branches': branches,
    'size': size,
    'modle': modle,
    'states': states,
  };

  carsitem({
    required this.id,
    required this.name,
    required this.states,
    required this.url,
    required this.branches,
    required this.dececription,
    required this.price,
    required this.modle,
    required this.size,
  });

  factory carsitem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return carsitem(
      id: doc.id,
      name: data['name'] ?? '',
      states: data['states'] ?? '',
      url: data['url'],
      branches: data['branches'] ?? '',
      dececription: data['dececription'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      modle: data['modle'] ?? '',
      size: data['size'] ?? '',
    );
  }
}
