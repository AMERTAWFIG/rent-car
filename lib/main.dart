import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:rent_car/Auth/signin.dart';
import 'package:rent_car/auth/signup.dart';
import 'package:rent_car/for_admin/addcars.dart';

import 'package:rent_car/for_admin/admindashboard.dart';
import 'package:rent_car/homepage.dart';
import 'package:rent_car/provider%20folder/branchesprovider.dart';
import 'package:rent_car/provider%20folder/carsproviders.dart';
import 'package:rent_car/provider%20folder/cartproviders.dart';
import 'package:rent_car/provider%20folder/myaccountprovider.dart';
import 'package:rent_car/provider%20folder/uaersprovider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Carsprovider()),
        ChangeNotifierProvider(create: (_) => Cartproviders()),
        ChangeNotifierProvider(create: (_) => Userprovider()),
        ChangeNotifierProvider(create: (_) => Myaccountprovider()),
        ChangeNotifierProvider(create: (_) => Branchesprovider()),
      ],

      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _Myappstste();
}

class _Myappstste extends State<MyApp> {
  sinout() async {
    await FirebaseAuth.instance.signOut();
  }

  /*
  @override
  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        Navigator.of(context).pushReplacementNamed("signin");
      } else {
        // sinout();
      }
    });
   
    super.initState();
  }
*/
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: (FirebaseAuth.instance.currentUser != null) ? Hompage() : Signin(),
      routes: {
        "signup": (context) => Signup(),
        "signin": (context) => Signin(),
        "Hompage": (context) => Hompage(),
        "admindashboard": (context) => AdminDashboard(),
        "addcars": (context) => Addcars(),
      },
    );
  }
}
