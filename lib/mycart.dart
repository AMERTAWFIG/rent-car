import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rent_car/provider%20folder/carsproviders.dart';
import 'package:rent_car/provider%20folder/cartproviders.dart';
import 'package:rent_car/forclasses/cartitem.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class Mycart extends StatefulWidget {
  @override
  State<Mycart> createState() => _MycartState();
}

class _MycartState extends State<Mycart> {
  late Future _cartFuture;
  final String userid = FirebaseAuth.instance.currentUser!.uid;

  @override
  void initState() {
    super.initState();

    _cartFuture = Provider.of<Cartproviders>(
      context,
      listen: false,
    ).showcars(userid);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("My Cart"),
      ),
      body: FutureBuilder(
        future: _cartFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return Consumer<Cartproviders>(
            builder: (context, cartProvider, child) {
              List<cartitem> cartlist = cartProvider.cartlist;

              if (cartlist.isEmpty) {
                return const Center(
                  child: Text(
                    "There is no rented car",
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }

              var carsdetails = cartlist.first;

              return ListView(
                children: [
                  const SizedBox(height: 10),
                  buildContainer(carsdetails.url, carsdetails.id),
                  const SizedBox(height: 10),
                  buildCard(
                    carsdetails.carname,
                    carsdetails.price,
                    carsdetails.modle,
                    carsdetails.size,
                    carsdetails.deliverylocation,
                    carsdetails.receivelocation,
                    carsdetails.createdat,
                  ),
                ],
              );
            },
          );
        },
      ),
      floatingActionButton: Consumer<Cartproviders>(
        builder: (context, cartProvider, child) {
          if (cartProvider.cartlist.isEmpty) return Container();

          final carsdetails = cartProvider.cartlist.first;

          return FloatingActionButton(
            backgroundColor: Colors.amber,
            onPressed: () async {
              AwesomeDialog(
                context: context,
                dialogType: DialogType.warning,
                headerAnimationLoop: false,
                animType: AnimType.topSlide,
                showCloseIcon: true,
                closeIcon: const Icon(Icons.close_fullscreen_outlined),
                title: 'Warning',
                desc: "Are you sure you want to cancel this car rental?",
                btnCancelOnPress: () {},
                onDismissCallback: (type) {
                  debugPrint('Dialog Dismiss from callback $type');
                },
                btnOkOnPress: () async {
                  String carId = carsdetails.carid;

                  await Provider.of<Carsprovider>(
                    context,
                    listen: false,
                  ).changstate(carId, "isbook");

                  await cartProvider.deletefromcart(userid, carsdetails.id);
                  _cartFuture = Provider.of<Cartproviders>(
                    context,
                    listen: false,
                  ).showcars(userid);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("it deleted succsufuly")),
                  );
                },
              ).show();

              /*
              bool? confirm = await _showConfirmDialog(context);
              if (confirm == true) {
                String carId = carsdetails.carid;

                await Provider.of<Carsprovider>(
                  context,
                  listen: false,
                ).changstate(carId, "isbook");

                await cartProvider.deletefromcart(userid, carsdetails.id);
                _cartFuture = Provider.of<Cartproviders>(
                  context,
                  listen: false,
                ).showcars(userid);
              }
              */
            },
            child: const Icon(Icons.delete, color: Colors.black),
          );
        },
      ),
    );
  }

  Future<bool?> _showConfirmDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Cancel Booking"),
        content: const Text("Are you sure you want to cancel this car rental?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes, Cancel"),
          ),
        ],
      ),
    );
  }

  Widget buildContainer(String image, String id) {
    return SizedBox(
      width: double.infinity,
      child: Center(
        child: Hero(
          tag: id,
          child: Image.network(
            image,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image, size: 100),
          ),
        ),
      ),
    );
  }

  Widget buildCard(
    String name,
    double price,
    String modle,
    String size,
    String deliverlocation,
    String receivelocation,
    DateTime? createdat,
  ) {
    return Card(
      elevation: 10,
      margin: const EdgeInsets.all(7),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Column(
                children: [
                  const Text(
                    "Go to take your car",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  Text(
                    "Booked at: ${createdat?.toLocal()}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _buildInfoRow(name, Icons.directions_car),
            const Divider(color: Colors.black),
            _buildInfoRow(modle, Icons.model_training),
            const Divider(color: Colors.black),
            _buildInfoRow(size, Icons.straighten),
            const Divider(color: Colors.black),
            _buildInfoRow("\$$price", Icons.attach_money),
            const Divider(color: Colors.black),
            _buildInfoRow("Receive: $receivelocation", Icons.location_on),
            const Divider(color: Colors.black),
            _buildInfoRow("Deliver: $deliverlocation", Icons.map),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blueGrey),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
