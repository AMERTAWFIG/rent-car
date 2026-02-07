import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';

import 'package:rent_car/sqflite.dart';

import 'package:rent_car/forclasses/cartitem.dart';

class Cartproviders with ChangeNotifier {
  List<cartitem> cartlist = [];
  final _user = FirebaseFirestore.instance;
  File? image;
  Dbclasess dbclasess = Dbclasess();

  Future<void> showcars(String userid) async {
    // final List dblist = await dbclasess.readdata("SELECT * FROM user ");

    final snapshot = await _user
        .collection('users')
        .doc(userid)
        .collection("cart")
        .get();
    cartlist = snapshot.docs.map((doc) => cartitem.fromFirestore(doc)).toList();
    notifyListeners();
  }

  Future<void> addtocart(String userid, cartitem cartitem) async {
    final existdata = await _user
        .collection('users')
        .doc(userid)
        .collection("cart")
        .get();
    if (existdata.docs.isNotEmpty) {
      throw Exception("you have rent car befor ");
    }
    await _user
        .collection("users")
        .doc(userid)
        .collection("cart")
        .add(cartitem.toMap());
  }

  Future<void> deletefromcart(String userid, String itemid) async {
    await _user
        .collection("users")
        .doc(userid)
        .collection("cart")
        .doc(itemid)
        .delete();
  }
}
