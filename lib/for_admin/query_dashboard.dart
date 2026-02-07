import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:rent_car/provider%20folder/carsproviders.dart';

class QueryDashboard extends StatelessWidget {
  QueryDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final cars_show = Provider.of<Carsprovider>(context, listen: false);
    return Scaffold(
      body: FutureBuilder(
        future: cars_show.showallcars(),
        builder: (Context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return Consumer<Carsprovider>(
            builder: (context, provider, child) {
              return ListView.builder(
                itemCount: 1,
                itemBuilder: (context, index) {
                  final num_of_car = provider.allcarlist.length;
                  int freecar = provider.allcarlist
                      .where((c) => c.states == "isbook")
                      .length;

                  int bookcar = provider.allcarlist
                      .where((c) => c.states == "book")
                      .length;
                  int rentcar = (num_of_car - bookcar) - freecar;
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        _statTile(
                          " number of car",
                          num_of_car.toString(),
                          Colors.blue,
                        ),
                        _statTile(
                          " the free car",
                          freecar.toString(),
                          Colors.blue,
                        ),
                        _statTile(
                          " the booking car ",
                          bookcar.toString(),
                          Colors.red,
                        ),
                        _statTile("rent car", rentcar.toString(), Colors.green),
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

Widget _statTile(String title, String value, Color color) {
  return Card(
    elevation: 3,
    child: ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: Text(
        value,
        style: TextStyle(
          fontSize: 20,
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
