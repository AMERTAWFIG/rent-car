import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:rent_car/trypackage/drodownpackg.dart';

import 'package:awesome_dialog/awesome_dialog.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final TextEditingController myemail = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool isloading = false;
  @override
  void dispose() {
    myemail.dispose();
    password.dispose();
    super.dispose();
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
                        image: AssetImage("images/img_car.jpg"),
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
                  "enter email and password to login",
                  style: TextStyle(fontSize: 15, color: Colors.black),
                ),
                Container(height: 20),

                AppTextField(
                  keyboardtype: TextInputType.emailAddress,
                  textEditingController: myemail,
                  title: "email",
                  hint: "enter the your email ",
                ),
                AppTextField(
                  textEditingController: password,
                  title: "password",
                  hint: "enter the your password ",
                ),
                Container(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () async {
                      if (myemail.text == "" || password.text == "") {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          headerAnimationLoop: false,
                          animType: AnimType.topSlide,
                          showCloseIcon: true,
                          closeIcon: const Icon(
                            Icons.close_fullscreen_outlined,
                          ),
                          title: 'error',
                          desc: "please dill the fieled  ",
                          btnCancelOnPress: () {},
                          onDismissCallback: (type) {
                            debugPrint('Dialog Dismiss from callback $type');
                          },
                          btnOkOnPress: () {},
                        ).show();
                        return;
                      }
                      try {
                        await FirebaseAuth.instance.sendPasswordResetEmail(
                          email: myemail.text,
                        );
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.success,
                          headerAnimationLoop: false,
                          animType: AnimType.topSlide,
                          showCloseIcon: true,
                          closeIcon: const Icon(
                            Icons.close_fullscreen_outlined,
                          ),
                          title: 'Warning',
                          desc:
                              "please go into your email and rest your password",
                          btnCancelOnPress: () {},
                          onDismissCallback: (type) {
                            debugPrint('Dialog Dismiss from callback $type');
                          },
                          btnOkOnPress: () {},
                        ).show();
                      } catch (e) {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.error,
                          headerAnimationLoop: false,
                          animType: AnimType.topSlide,
                          showCloseIcon: true,
                          closeIcon: const Icon(
                            Icons.close_fullscreen_outlined,
                          ),
                          title: 'Warning',
                          desc: "the email is invalied",
                          btnCancelOnPress: () {},
                          onDismissCallback: (type) {
                            debugPrint('Dialog Dismiss from callback $type');
                          },
                          btnOkOnPress: () {},
                        ).show();
                      }
                    },
                    child: Text(
                      "forgit password ",
                      style: TextStyle(fontSize: 15, color: Colors.blue),
                    ),
                  ),
                ),
                Container(height: 20),
              ],
            ),
            MaterialButton(
              height: 45,
              onPressed: isloading
                  ? null
                  : () async {
                      if (myemail.text.isEmpty || password.text.isEmpty) {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.warning,
                          headerAnimationLoop: false,
                          animType: AnimType.topSlide,
                          showCloseIcon: true,
                          closeIcon: const Icon(
                            Icons.close_fullscreen_outlined,
                          ),
                          title: 'Warning',
                          desc: "pleas enter data  ",
                          btnCancelOnPress: () {},
                          onDismissCallback: (type) {
                            debugPrint('Dialog Dismiss from callback $type');

                            setState(() => isloading = false);
                          },
                          btnOkOnPress: () {},
                        ).show();
                      } else {
                        try {
                          setState(() => isloading = true);
                          await FirebaseAuth.instance
                              .signInWithEmailAndPassword(
                                email: myemail.text.trim(),
                                password: password.text,
                              );
                          String id = FirebaseAuth.instance.currentUser!.uid;
                          DocumentSnapshot<Map<String, dynamic>> query =
                              await FirebaseFirestore.instance
                                  .collection("users")
                                  .doc(id)
                                  .get();
                          if (query.exists) {
                            if (query["role"] == "user" ||
                                query["role"] == "User") {
                              Navigator.of(
                                context,
                              ).pushReplacementNamed("Hompage");
                            } else {
                              Navigator.of(
                                context,
                              ).pushReplacementNamed("admindashboard");
                            }
                          }
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'user-not-found') {
                            AwesomeDialog(
                              context: context,
                              dialogType: DialogType.warning,
                              headerAnimationLoop: false,
                              animType: AnimType.topSlide,
                              showCloseIcon: true,
                              closeIcon: const Icon(
                                Icons.close_fullscreen_outlined,
                              ),
                              title: 'Warning',
                              desc: "the user not found",
                              btnCancelOnPress: () {},
                              onDismissCallback: (type) {
                                debugPrint(
                                  'Dialog Dismiss from callback $type',
                                );

                                setState(() => isloading = false);
                              },
                              btnOkOnPress: () {},
                            ).show();
                          } else if (e.code == 'wrong-password') {
                            AwesomeDialog(
                              context: context,
                              dialogType: DialogType.warning,
                              headerAnimationLoop: false,
                              animType: AnimType.topSlide,
                              showCloseIcon: true,
                              closeIcon: const Icon(
                                Icons.close_fullscreen_outlined,
                              ),
                              title: 'Warning',
                              desc: "the passord is wrong",
                              btnCancelOnPress: () {},
                              onDismissCallback: (type) {
                                debugPrint(
                                  'Dialog Dismiss from callback $type',
                                );
                                setState(() => isloading = false);
                              },
                              btnOkOnPress: () {},
                            ).show();
                          } else {
                            AwesomeDialog(
                              context: context,
                              dialogType: DialogType.warning,
                              headerAnimationLoop: false,
                              animType: AnimType.topSlide,
                              showCloseIcon: true,
                              closeIcon: const Icon(
                                Icons.close_fullscreen_outlined,
                              ),
                              title: 'Warning',
                              desc: "email or password is not correct",
                              btnCancelOnPress: () {},
                              onDismissCallback: (type) {
                                debugPrint(
                                  'Dialog Dismiss from callback $type',
                                );
                                setState(() => isloading = false);
                              },
                              btnOkOnPress: () {},
                            ).show();
                          }
                        }
                      }
                    },

              color: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: isloading
                  ? CircularProgressIndicator()
                  : Text("Login", style: TextStyle(fontSize: 20)),
            ),
            Container(height: 15),
            Container(
              alignment: Alignment.topCenter,
              child: Text("Login with", style: TextStyle(fontSize: 15)),
            ),
            Container(height: 15),
            Container(
              child: Row(
                children: [
                  Expanded(
                    child: IconButton(
                      iconSize: 70,
                      color: Colors.blue,
                      hoverColor: Colors.deepOrange,
                      onPressed: () {},
                      icon: Icon(Icons.apple),
                    ),
                  ),
                  Expanded(
                    child: IconButton(
                      iconSize: 70,
                      color: Colors.blue,
                      hoverColor: Colors.deepOrange,
                      onPressed: () {},
                      icon: Icon(Icons.facebook),
                    ),
                  ),
                  Expanded(
                    child: IconButton(
                      iconSize: 70,
                      color: Colors.blue,
                      hoverColor: Colors.deepOrange,
                      onPressed: () {
                        // signInWithGoogle();
                      },
                      icon: Icon(Icons.wb_twilight),
                    ),
                  ),
                ],
              ),
            ),
            Container(height: 20),
            InkWell(
              onTap: () {
                Navigator.of(context).pushReplacementNamed("signup");
              },
              child: Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Do not have account? ",
                        style: TextStyle(fontSize: 16),
                      ),
                      TextSpan(
                        text: "Register",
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
