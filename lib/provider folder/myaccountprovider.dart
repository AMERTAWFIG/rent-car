import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:rent_car/forclasses/useritem.dart';
import 'package:rent_car/sqflite.dart';

class Myaccountprovider with ChangeNotifier {
  List<Useritem> datalist = [];

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Dbclasess dbclasess = Dbclasess();
  Future<void> syncDataWithFirebase() async {
    notifyListeners();

    try {
      String? uid = _auth.currentUser?.uid;
      if (uid != null) {
        DocumentSnapshot userDoc = await _firestore
            .collection('users')
            .doc(uid)
            .get()
            .timeout(const Duration(seconds: 5));
        if (userDoc.exists) {
          Useritem firebaseUser = Useritem.fromFirestore(userDoc);
          //await dbclasess.mydeletdatabase();
          await dbclasess.deletdata("DELETE FROM user");
          await dbclasess.insertdata(
            "INSERT INTO user(id, name, email, role) VALUES('${firebaseUser.id}', '${firebaseUser.name}', '${firebaseUser.email}', '${firebaseUser.role}')",
          );
        }
        await showdata();
      }
    } catch (e) {}
    await showdata();
  }

  Future<void> showdata() async {
    Dbclasess dbclasess = Dbclasess();
    final List<Map<String, dynamic>> maps = await dbclasess.readdata(
      "SELECT * FROM user",
    );

    datalist = maps.map((item) {
      return Useritem(
        id: item['id'].toString(),
        name: item['name'] ?? '',
        email: item['email'] ?? '',
        role: item['role'] ?? '',
      );
    }).toList();

    notifyListeners();
  }
}
