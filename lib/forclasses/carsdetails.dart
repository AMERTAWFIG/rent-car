import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:provider/provider.dart';
import 'package:rent_car/forclasses/caritem.dart';
import 'package:rent_car/provider folder/carsproviders.dart';
import 'package:rent_car/provider%20folder/cartproviders.dart';
import 'package:rent_car/forclasses/cartitem.dart';

class Carsdetails extends StatelessWidget {
  final String id;
  final String delivery;
  final String receive;
  final int num;

  const Carsdetails({
    super.key,
    required this.id,
    required this.delivery,
    required this.receive,
    required this.num,
  });

  @override
  Widget build(BuildContext context) {
    List<carsitem> casrsdatails = Provider.of<Carsprovider>(
      context,
      listen: true,
    ).carlist;
    final Caritem = Provider.of<Cartproviders>(context, listen: false);
    final Pro_for_updatecar = Provider.of<Carsprovider>(context, listen: false);
    final userid = FirebaseAuth.instance.currentUser!.uid;
    var filteredItem;
    try {
      filteredItem = casrsdatails.firstWhere((element) => element.id == id);
    } catch (e) {
      filteredItem = null;
    }

    if (filteredItem == null) {
      return Scaffold(body: Center(child: Text(" there is no car ")));
    }
    final casr = cartitem(
      id: '',
      url: filteredItem.url,
      price: filteredItem.price,
      modle: filteredItem.modle,
      size: filteredItem.size,
      branches: filteredItem.branches,
      carname: filteredItem.name,
      carid: filteredItem.id,
      receivelocation: receive,
      deliverylocation: delivery,
      num_of_day: num,
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: filteredItem == null ? null : Text(filteredItem.name),
      ),
      body: filteredItem == null
          ? null
          : ListView(
              children: [
                SizedBox(height: 10),
                buildContainer(filteredItem.url, filteredItem.id),
                SizedBox(height: 10),
                buildCard(
                  filteredItem.name,
                  filteredItem.dececription,
                  filteredItem.price,
                  filteredItem.modle,
                  filteredItem.size,
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: () async {
          try {
            await Caritem.addtocart(userid, casr);
            await Pro_for_updatecar.changstate(filteredItem.id, "book");
            Navigator.pop(context);
          } catch (e) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(e.toString())));
          }
        },
        child: Icon(Icons.car_rental, color: Colors.black),
      ),
    );
  }

  Container buildContainer(String image, String id) {
    return Container(
      width: double.infinity,
      child: Center(
        child: Hero(
          tag: id,
          child: image.isURL
              ? Image.network(image)
              : Icon(Icons.car_crash, size: 150),
        ),
      ),
    );
  }

  Card buildCard(
    String name,
    String desc,
    double price,
    String modle,
    String size,
  ) {
    return Card(
      elevation: 10,
      margin: EdgeInsets.all(7),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Text(
                "Per a day",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Text(
              name,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Divider(color: Colors.black),
            Text(
              desc,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
            Divider(color: Colors.black),
            Text(
              modle,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Divider(color: Colors.black),
            Text(
              size,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Divider(color: Colors.black),
            Text(
              "\$$price",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
