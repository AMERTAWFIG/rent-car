import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:rent_car/homscreen.dart';
import 'package:rent_car/messagepae.dart';
import 'package:rent_car/mycart.dart';
import 'package:rent_car/myaccount.dart';

class Hompage extends StatefulWidget {
  const Hompage({super.key});

  @override
  State<Hompage> createState() => _HompageState();
}

class _HompageState extends State<Hompage> {
  List<Widget> paglist = [Myaccount(), Mycart(), Messagepage(), Homscreen()];
  int selectedindex = 3;
  cheack() async {
    String id = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot<Map<String, dynamic>> query = await FirebaseFirestore
        .instance
        .collection("users")
        .doc(id)
        .get();

    if (query.exists) {
      if (query["role"] == "admin" || query["role"] == "Admin") {
        Navigator.of(context).pushReplacementNamed("signin");
      }
    }
  }

  @override
  void initState() {
    cheack();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedindex,
        selectedItemColor: const Color.fromARGB(255, 200, 39, 15),
        backgroundColor: Colors.white10,
        unselectedItemColor: Colors.blueAccent,
        unselectedLabelStyle: TextStyle(color: Colors.blue, fontSize: 15),
        iconSize: 25,

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "myaccount",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_travel),
            label: "mycart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.sledding), label: "messag"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
        ],
        onTap: (val) {
          setState(() {
            selectedindex = val;
          });
        },
        selectedFontSize: 20,
      ),
      body: Container(child: paglist.elementAt(selectedindex)),
    );
  }
}
