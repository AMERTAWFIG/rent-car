import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:rent_car/for_admin/cardashboard.dart';
import 'package:rent_car/for_admin/query_dashboard.dart';
import 'package:rent_car/for_admin/showbrandhes.dart';
import 'package:rent_car/for_admin/user_dashboard.dart';
import 'package:rent_car/myaccount.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final List<Tab> myTabs = [
    Tab(text: "Statistics"),
    Tab(text: "usrs"),
    Tab(text: "cars"),
    Tab(text: "branches"),
  ];

  cheack() async {
    String id = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot<Map<String, dynamic>> query = await FirebaseFirestore
        .instance
        .collection("users")
        .doc(id)
        .get();

    if (query.exists) {
      if (query["role"] == "user" || query["role"] == "User") {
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
    return DefaultTabController(
      length: myTabs.length,
      child: Scaffold(
        drawer: Drawer(child: Myaccount()),
        appBar: AppBar(
          title: const Text(
            'لوحة تحكم المسؤول',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color.fromARGB(255, 126, 126, 215),
          foregroundColor: Colors.white,
          bottom: const TabBar(
            isScrollable: true,
            indicatorColor: Color.fromARGB(255, 255, 255, 255),
            indicatorSize: TabBarIndicatorSize.label,

            labelColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.analytics), text: "Statistics"),
              Tab(icon: Icon(Icons.people), text: "Users"),
              Tab(icon: Icon(Icons.directions_car), text: "Cars"),
              Tab(icon: Icon(Icons.store), text: "Branches"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            QueryDashboard(),
            UserDashboard(),
            Cardashboard(),
            Showbrandhes(),
          ],
        ),
      ),
    );
  }
}
