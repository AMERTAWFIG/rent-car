import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rent_car/forclasses/caritem.dart';
import 'package:rent_car/homscreen.dart';
import 'package:rent_car/provider%20folder/carsproviders.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class Addcars extends StatefulWidget {
  @override
  _addcarState createState() => _addcarState();
}

class _addcarState extends State<Addcars> {
  var price = TextEditingController();
  var branches = TextEditingController();
  var size = TextEditingController();
  var modle = TextEditingController();
  var url = TextEditingController();
  var states = TextEditingController();
  var dececription = TextEditingController();
  var name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double Price = double.tryParse(price.text) ?? 0.0;
    states.text = "isbook";
    final cars = carsitem(
      id: '',
      name: name.text,
      states: states.text,
      url: url.text,
      branches: branches.text,
      dececription: dececription.text,
      price: Price,
      modle: modle.text,
      size: size.text,
    );

    return Scaffold(
      appBar: AppBar(title: Text('Add car')),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "name",
                hintText: "Add name",
              ),
              controller: name,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "dececription",
                hintText: "Add dececription",
              ),
              controller: dececription,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "size",
                hintText: "Add size",
              ),
              controller: size,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "modle",
                hintText: "Add modle",
              ),
              controller: modle,
            ),

            TextField(
              readOnly: true,
              decoration: InputDecoration(labelText: "states"),
              controller: states,
            ),

            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Price",
                hintText: "Add price",
              ),
              controller: price,
            ),

            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.url,
              decoration: InputDecoration(
                labelText: "Image Url",
                hintText: "Paste your image url here",
              ),

              controller: url,
            ),
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Branches",
                hintText: "Add Branches",
              ),
              onTap: () async {
                final select = await showSearch(
                  context: context,
                  delegate: Mydelegate(),
                );
                if (select != null) {
                  branches.text = select;
                }

                setState(() {});
              },

              controller: branches,
            ),
            SizedBox(height: 30),
            Consumer<Carsprovider>(
              builder: (ctx, value, _) => MaterialButton(
                color: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text("Add a car", style: TextStyle(fontSize: 20)),

                onPressed: () async {
                  if (name.text.isEmpty ||
                      dececription.text.isEmpty ||
                      price.text.isEmpty ||
                      size.text.isEmpty ||
                      states.text.isEmpty ||
                      branches.text.isEmpty ||
                      url.text.isEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("please fill the fieled"),
                        );
                      },
                    );
                    /*
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.warning,
                      headerAnimationLoop: false,
                      animType: AnimType.topSlide,
                      showCloseIcon: true,
                      closeIcon: const Icon(Icons.close_fullscreen_outlined),
                      title: 'Warning',
                      desc: "  please full of the data",
                      btnCancelOnPress: () {},
                      onDismissCallback: (type) {
                        debugPrint('Dialog Dismiss from callback $type');
                      },
                    );
                    */
                  } else {
                    try {
                      setState(() {});
                      await value.addcars(cars);
                      Navigator.pop(context);
                    } catch (e) {
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.warning,
                        headerAnimationLoop: false,
                        animType: AnimType.topSlide,
                        showCloseIcon: true,
                        closeIcon: const Icon(Icons.close_fullscreen_outlined),
                        title: 'Warning',
                        desc: " the error is ${e.toString()}",
                        btnCancelOnPress: () {},
                        onDismissCallback: (type) {
                          debugPrint('Dialog Dismiss from callback $type');
                        },
                      );
                      print(e);
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
