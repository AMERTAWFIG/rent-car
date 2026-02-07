import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:get_x/utils.dart';
import 'package:rent_car/sqflite.dart';
import 'package:rent_car/trypackage/drodownpackg.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SigninState();
}

class _SigninState extends State<Signup> {
  final TextEditingController username = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  Dbclasess mydbclas = Dbclasess();
  CollectionReference usersval = FirebaseFirestore.instance.collection("users");
  Future<void>? adduser(String id) {
    return usersval.doc(id).set({
      "name": username.text,
      "role": "user",
      "email": email.text,
    });
  }

  Future<void>? addusertodb(String id) {
    return mydbclas.insertdata(
      'INSERT INTO Test(name, value, num) VALUES(" $id,${username.text}",  ${email.text})',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 10),
                Center(
                  child: Container(
                    width: 70,
                    height: 70,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 213, 212, 212),
                      image: DecorationImage(
                        image: AssetImage("images/amer.png"),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(70),
                    ),
                  ),
                ),
                Container(height: 10),
                Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "enter name, email and password to signup",
                  style: TextStyle(fontSize: 15, color: Colors.black),
                ),
                Container(height: 15),

                AppTextField(
                  textEditingController: username,
                  title: "user name",
                  hint: "enter  your name ",
                ),
                AppTextField(
                  keyboardtype: TextInputType.emailAddress,
                  textEditingController: email,
                  title: "email",
                  hint: "enter  your email ",
                ),
                AppTextField(
                  textEditingController: password,
                  title: "password",
                  hint: "enter  your password ",
                ),

                Container(height: 20),
              ],
            ),
            MaterialButton(
              height: 45,
              onPressed: () async {
                if (!email.text.isEmail ||
                    username.text.isEmpty ||
                    password.text.isEmpty) {
                  AwesomeDialog(
                    context: context,
                    dialogType: DialogType.warning,
                    headerAnimationLoop: false,
                    animType: AnimType.topSlide,
                    showCloseIcon: true,
                    closeIcon: const Icon(Icons.close_fullscreen_outlined),
                    title: 'Warning',
                    desc: "enter the data correctly",
                    btnCancelOnPress: () {},
                    onDismissCallback: (type) {
                      debugPrint('Dialog Dismiss from callback $type');
                    },
                    btnOkOnPress: () {},
                  ).show();
                } else {
                  try {
                    UserCredential usercr = await FirebaseAuth.instance
                        .createUserWithEmailAndPassword(
                          email: email.text,
                          password: password.text,
                        );
                    String uid = await usercr.user!.uid;

                    adduser(uid);
                    //addusertodb(uid);
                    Navigator.of(context).pushReplacementNamed("signin");
                  } on FirebaseAuthException catch (e) {
                    if (e.code == 'weak-password') {
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.warning,
                        headerAnimationLoop: false,
                        animType: AnimType.topSlide,
                        showCloseIcon: true,
                        closeIcon: const Icon(Icons.close_fullscreen_outlined),
                        title: 'Warning',
                        desc: "the passowrd is two weak",
                        btnCancelOnPress: () {},
                        onDismissCallback: (type) {
                          debugPrint('Dialog Dismiss from callback $type');
                        },
                        btnOkOnPress: () {},
                      ).show();
                    } else if (e.code == 'email-already-in-use') {
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.warning,
                        headerAnimationLoop: false,
                        animType: AnimType.topSlide,
                        showCloseIcon: true,
                        closeIcon: const Icon(Icons.close_fullscreen_outlined),
                        title: 'Warning',
                        desc: "the email is already in use",
                        btnCancelOnPress: () {},
                        onDismissCallback: (type) {
                          debugPrint('Dialog Dismiss from callback $type');
                        },
                        btnOkOnPress: () {},
                      ).show();
                    }
                  } catch (e) {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.warning,
                      headerAnimationLoop: false,
                      animType: AnimType.topSlide,
                      showCloseIcon: true,
                      closeIcon: const Icon(Icons.close_fullscreen_outlined),
                      title: 'Warning',
                      desc: "there is some error",
                      btnCancelOnPress: () {},
                      onDismissCallback: (type) {
                        debugPrint('Dialog Dismiss from callback $type');
                      },
                      btnOkOnPress: () {},
                    ).show();
                  }
                }
              },

              color: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text("Login", style: TextStyle(fontSize: 20)),
            ),
            Container(height: 15),
            Container(
              alignment: Alignment.topCenter,
              child: Text("Login with", style: TextStyle(fontSize: 15)),
            ),
            Container(height: 10),
            Container(
              child: Row(
                children: [
                  Expanded(
                    child: IconButton(
                      iconSize: 60,
                      color: Colors.blue,
                      hoverColor: Colors.deepOrange,
                      onPressed: () {},
                      icon: Icon(Icons.apple),
                    ),
                  ),
                  Expanded(
                    child: IconButton(
                      iconSize: 60,
                      color: Colors.blue,
                      hoverColor: Colors.deepOrange,
                      onPressed: () {},
                      icon: Icon(Icons.facebook),
                    ),
                  ),
                  Expanded(
                    child: IconButton(
                      iconSize: 60,
                      color: Colors.blue,
                      hoverColor: Colors.deepOrange,
                      onPressed: () {},
                      icon: Icon(Icons.wb_twilight),
                    ),
                  ),
                ],
              ),
            ),
            Container(height: 20),
            InkWell(
              onTap: () {
                Navigator.of(context).pushReplacementNamed("signin");
              },
              child: Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "I have an account? ",
                        style: TextStyle(fontSize: 16),
                      ),
                      TextSpan(
                        text: "Login",
                        style: TextStyle(color: Colors.blue, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
