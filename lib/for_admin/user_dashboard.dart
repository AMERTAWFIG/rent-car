import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
//import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:rent_car/forclasses/useritem.dart';

import 'package:rent_car/provider%20folder/uaersprovider.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final Usershow = Provider.of<Userprovider>(context, listen: false);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 126, 126, 215),
        onPressed: () => _showAddUserDialog(context),
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
      body: FutureBuilder(
        future: Usershow.showuser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return Consumer<Userprovider>(
            builder: (context, provider, child) {
              return ListView.builder(
                itemCount: provider.userlist.length,
                itemBuilder: (context, index) {
                  final user = provider.userlist[index];

                  return ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(user.name),
                    subtitle: Text("validatiy: ${user.role}"),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

void _showAddUserDialog(BuildContext context) {
  String name = "";
  String role = "User";
  String email = "";
  String password = "";
  bool isloading = false;
  add() async {
    isloading = true;
    if (name.isEmpty || email.isEmpty || password.isEmpty || role.isEmpty) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.warning,
        headerAnimationLoop: false,
        animType: AnimType.topSlide,
        showCloseIcon: true,
        closeIcon: const Icon(Icons.close_fullscreen_outlined),
        title: 'Warning',
        desc: "please fill the data",
        btnCancelOnPress: () {},
        onDismissCallback: (type) {
          debugPrint('Dialog Dismiss from callback $type');
        },
        btnOkOnPress: () {},
      ).show();
      isloading = false;
    } else {
      try {
        isloading = true;
        final User_item = Provider.of<Userprovider>(context, listen: false);
        UserCredential usercr = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);
        String uid = await usercr.user!.uid;

        final users = Useritem(id: uid, name: name, email: email, role: role);
        await User_item.adduser(uid, users);
        await User_item.showuser();
        if (context.mounted) Navigator.pop(context);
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
          isloading = false;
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
          isloading = false;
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
          desc: e.toString(),
          btnCancelOnPress: () {},
          onDismissCallback: (type) {
            debugPrint('Dialog Dismiss from callback $type');
          },
          btnOkOnPress: () {},
        ).show();
        isloading = false;
      }
    }
  }

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("إضافة مستخدم جديد"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            decoration: const InputDecoration(labelText: "name"),
            onChanged: (v) => name = v,
          ),
          TextField(
            decoration: const InputDecoration(labelText: "email"),
            onChanged: (v) => email = v,
          ),
          TextField(
            decoration: const InputDecoration(labelText: "password"),
            onChanged: (v) => password = v,
          ),

          DropdownButtonFormField(
            initialValue: role,
            items: [
              "User",
              "Admin",
            ].map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
            onChanged: (v) => role = v.toString(),
            decoration: const InputDecoration(labelText: "الصلاحية"),
          ),
        ],
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("إلغاء"),
        ),
        ElevatedButton(
          onPressed: () async {
            if (name.isEmpty ||
                email.isEmpty ||
                password.isEmpty ||
                role.isEmpty) {
              AwesomeDialog(
                context: context,
                dialogType: DialogType.warning,
                headerAnimationLoop: false,
                animType: AnimType.topSlide,
                showCloseIcon: true,
                closeIcon: const Icon(Icons.close_fullscreen_outlined),
                title: 'Warning',
                desc: "please fill the data",
                btnCancelOnPress: () {},
                onDismissCallback: (type) {
                  debugPrint('Dialog Dismiss from callback $type');
                },
                btnOkOnPress: () {},
              ).show();
            } else {
              try {
                final User_item = Provider.of<Userprovider>(
                  context,
                  listen: false,
                );
                UserCredential usercr = await FirebaseAuth.instance
                    .createUserWithEmailAndPassword(
                      email: email,
                      password: password,
                    );

                String uid = await usercr.user!.uid;
                //  FirebaseAuth.instance.signOut();
                final users = Useritem(
                  id: uid,
                  name: name,
                  email: email,
                  role: role,
                );
                await User_item.adduser(uid, users);
                await User_item.showuser();
                if (context.mounted) Navigator.pop(context);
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
                  desc: e.toString(),
                  btnCancelOnPress: () {},
                  onDismissCallback: (type) {
                    debugPrint('Dialog Dismiss from callback $type');
                  },
                  btnOkOnPress: () {},
                ).show();
              } finally {
                // FirebaseAuth.instance.signOut();
              }
            }
          },

          child: Text("إضافة"),
        ),
      ],
    ),
  );
}
