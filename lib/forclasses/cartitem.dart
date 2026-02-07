import 'package:cloud_firestore/cloud_firestore.dart';

class cartitem {
  final String id;
  final String carname;
  final String carid;
  final String url;
  final String modle;
  final String size;
  final String branches;
  final double price;
  final DateTime? createdat;
  final String receivelocation;
  final String deliverylocation;
  final int num_of_day;
  cartitem({
    required this.id,
    required this.carname,
    required this.carid,
    required this.url,
    required this.branches,

    required this.price,
    required this.modle,
    required this.size,
    this.createdat,
    required this.receivelocation,
    required this.deliverylocation,
    required this.num_of_day,
  });
  Map<String, dynamic> toMap() => {
    'carname': carname,
    'url': url,
    "carid": carid,
    'branches': branches,
    'price': price,
    'modle': modle,
    'size': size,
    'createdat': createdat != null
        ? Timestamp.fromDate(createdat!)
        : FieldValue.serverTimestamp(),
    'receivelocation': receivelocation,
    'deliverylocation': deliverylocation,
    'num_of_day': num_of_day,
  };
  factory cartitem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return cartitem(
      id: doc.id,
      carname: data['carname'] ?? '',
      carid: data['carid'] ?? '',
      url: data['url'],
      branches: data['branches'] ?? '',

      price: (data['price'] ?? 0).toDouble(),
      modle: data['modle'] ?? '',
      size: data['size'] ?? '',
      createdat: data['createdat'] != null
          ? (data['createdat'] as Timestamp).toDate()
          : null,
      num_of_day: data['num_of_day'] is int
          ? data['num_of_day']
          : int.parse((data['num_of_day'] ?? 0).toString()),
      receivelocation: data['receivelocation'] ?? '',
      deliverylocation: data['deliverylocation'] ?? '',
    );
  }
}
