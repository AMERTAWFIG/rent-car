import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';

import 'package:rent_car/forclasses/caritem.dart';
import 'package:rent_car/forclasses/rentedcaritem.dart';

class Carsprovider with ChangeNotifier {
  List<carsitem> carlist = [];
  List<carsitem> allcarlist = [];
  final _cars = FirebaseFirestore.instance;
  File? image;

  Future<void> showcars() async {
    final snapshot = await _cars
        .collection('cars')
        .where("states", isEqualTo: "isbook")
        .get();
    carlist = snapshot.docs.map((doc) => carsitem.fromFirestore(doc)).toList();
    notifyListeners();
  }

  Future<void> addcars(carsitem items) async {
    await _cars.collection('cars').add(items.toMap());

    notifyListeners();
  }

  Future<void> showallcars() async {
    final snapshot = await _cars.collection('cars').get();
    allcarlist = snapshot.docs
        .map((doc) => carsitem.fromFirestore(doc))
        .toList();
    notifyListeners();
  }

  Future<void> changstate(String carid, String states) async {
    await _cars.collection('cars').doc(carid).update({"states": states});
    await showcars();
    notifyListeners();
  }

  /*
  Future<void> unrentcar(String carid) async {
    await _cars.collection('cars').doc(carid).update({"states": "isbook"});
    await showcars();
    notifyListeners();
  }
*/
  Future<bool> deletcar(String carid, String state) async {
    if (state == "isbook") {
      await _cars.collection('cars').doc(carid).delete();
      await showcars();
      notifyListeners();
      return true;
    }
    return false;
  }
}
