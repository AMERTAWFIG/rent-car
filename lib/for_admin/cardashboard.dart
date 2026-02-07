import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
//import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:rent_car/forclasses/rentedcaritem.dart';

import 'package:rent_car/provider%20folder/carsproviders.dart';
//import 'package:rent_car/forclasses/carsdetails.dart';

class Cardashboard extends StatelessWidget {
  const Cardashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final cars_show = Provider.of<Carsprovider>(context, listen: false);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, "addcars"),
        child: const Icon(Icons.person_add),
      ),
      body: FutureBuilder(
        future: cars_show.showallcars(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return Consumer<Carsprovider>(
            builder: (context, provider, child) {
              return ListView.builder(
                itemCount: provider.allcarlist.length,
                itemBuilder: (context, index) {
                  final cars = provider.allcarlist[index];

                  return ListTile(
                    title: Text(cars.name),
                    subtitle: Text("branche: ${cars.branches}"),
                    trailing: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: cars.states == "book"
                                ? Colors.red[50]
                                : Colors.green[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: cars.states == "book"
                                  ? Colors.red.shade200
                                  : Colors.green.shade200,
                            ),
                          ),

                          child: Text(
                            style: TextStyle(
                              color: cars.states == "book"
                                  ? Colors.red[700]
                                  : Colors.green[700],
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                            cars.states == "book"
                                ? "booking"
                                : cars.states == "rent"
                                ? "rented"
                                : "free",
                          ),
                        ),
                        const SizedBox(width: 6),

                        GestureDetector(
                          onTap: () async {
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
                              desc: "do you want to delet the car",
                              btnCancelOnPress: () {},
                              onDismissCallback: (type) {
                                debugPrint(
                                  'Dialog Dismiss from callback $type',
                                );
                              },
                              btnOkOnPress: () async {
                                bool response = await provider.deletcar(
                                  cars.id,
                                  cars.states,
                                );
                                if (response) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("it deleted succsufuly"),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "you can not delet car when it is bookin or rented",
                                      ),
                                    ),
                                  );
                                }
                              },
                            ).show();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 4.0),
                            child: Icon(
                              Icons.delete_outline,
                              color: Colors.red[300],
                              size: 27,
                            ),
                          ),
                        ),
                      ],
                    ),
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
