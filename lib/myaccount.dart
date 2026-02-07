import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:rent_car/provider%20folder/myaccountprovider.dart';

import 'package:provider/provider.dart';

class Myaccount extends StatefulWidget {
  const Myaccount({super.key});

  @override
  State<Myaccount> createState() => _MyaccountState();
}

class _MyaccountState extends State<Myaccount> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Myaccountprovider>(
        context,
        listen: false,
      ).syncDataWithFirebase();
    });
  }

  @override
  Widget build(BuildContext context) {
    signOut() async {
      await FirebaseAuth.instance.signOut();
      Navigator.of(context).pushReplacementNamed("signin");
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("My Account", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: signOut,
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<Myaccountprovider>(
        builder: (context, provider, child) {
          if (provider.datalist.isEmpty) {
            return const Center(child: Text("No User Data Found"));
          }

          final user = provider.datalist[0];

          return ListView(
            padding: const EdgeInsets.all(10),
            children: [
              const SizedBox(height: 10),
              const Center(
                child: CircleAvatar(
                  radius: 50,
                  child: Icon(Icons.person, size: 50),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 10,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _infoSection("Name", user.name),
                      const Divider(),
                      _infoSection("Email", user.email),
                      const Divider(),
                      _infoSection("Role", user.role),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _infoSection(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
