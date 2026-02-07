import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rent_car/forclasses/branchesitem.dart';
//import 'package:rent_car/forclasses/carsitem.dart';
import 'package:rent_car/forclasses/caritem.dart';

class Branchesprovider with ChangeNotifier {
  List<carsitem> carlistinbranche = [];
  List<Branchesitem> branches = [];
  final _cars = FirebaseFirestore.instance;
  File? image;

  Future<void> showcars_in_branche() async {
    final snapshot = await _cars.collection('cars').get();
    carlistinbranche = snapshot.docs
        .map((doc) => carsitem.fromFirestore(doc))
        .toList();
    //notifyListeners();
  }

  Future<void> show_branches() async {
    final snapshot = await _cars.collection('branches').get();
    branches = snapshot.docs
        .map((doc) => Branchesitem.fromFirestore(doc))
        .toList();
    showcars_in_branche();
    // notifyListeners();
  }

  Future<void> addbranches(Branchesitem items) async {
    await _cars.collection('branches').add(items.toMap());

    notifyListeners();
  }

  Future<void> deletebranch(String brancheid) async {
    if (carlistinbranche.isNotEmpty) {
      throw Exception("you can not delete the branches whele there is a car ");
    }
    await _cars.collection('branches').doc(brancheid).delete();

    notifyListeners();
  }
}
