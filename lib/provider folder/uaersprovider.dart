import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:rent_car/forclasses/useritem.dart';

class Userprovider with ChangeNotifier {
  List<Useritem> userlist = [];
  final _cars = FirebaseFirestore.instance;
  File? image;

  Future<void> showuser() async {
    final snapshot = await _cars.collection('users').get();
    userlist = snapshot.docs.map((doc) => Useritem.fromFirestore(doc)).toList();
    notifyListeners();
  }

  Future<void> adduser(String id, Useritem item) async {
    await _cars.collection('users').doc(id).set(item.toMap());

    notifyListeners();
  }
}
