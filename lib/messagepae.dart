import 'package:flutter/material.dart';

class Messagepage extends StatelessWidget {
  Messagepage({super.key});
  GlobalKey<ScaffoldState> mykey = GlobalKey();
  TextEditingController age = TextEditingController();
  TextEditingController name = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text("message")),
      body: Center(
        child: Text(
          "in the future in sha Allah",
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}
