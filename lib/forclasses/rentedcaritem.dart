import 'package:cloud_firestore/cloud_firestore.dart';

class Rentedcaritem {
  final String id;
  final String carname;
  final String carid;
  final String url;
  final String modle;
  final String size;
  final String branches;
  final double price;
  final DateTime? createdat;
  final String rentedby;
  final String phonenumber;
  final int num_of_day;
  Rentedcaritem({
    required this.id,
    required this.carname,
    required this.carid,
    required this.url,
    required this.branches,

    required this.price,
    required this.modle,
    required this.size,
    this.createdat,
    required this.rentedby,
    required this.phonenumber,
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
    'rentedby': rentedby,
    'phonenumber': phonenumber,
    'num_of_day': num_of_day,
  };
  factory Rentedcaritem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Rentedcaritem(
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
      rentedby: data['rentedby'] ?? '',
      phonenumber: data['phonenumber'] ?? '',
    );
  }
}
