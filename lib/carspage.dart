import 'package:flutter/material.dart';
import 'package:get_x/utils.dart';
//import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:rent_car/forclasses/carsdetails.dart';
import 'package:rent_car/provider%20folder/carsproviders.dart';

class Carspage extends StatefulWidget {
  final String firstlocation;
  final String secondlocation;
  final int numb;

  Carspage({
    super.key,
    required this.firstlocation,
    required this.secondlocation,
    required this.numb,
  });

  @override
  State<Carspage> createState() => _CarspageState();
}

class _CarspageState extends State<Carspage> {
  late Future cars_future;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    cars_future = Provider.of<Carsprovider>(context, listen: false).showcars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("carspage", style: TextStyle(color: Colors.white)),
      ),
      body: FutureBuilder(
        future: cars_future,
        builder: (Context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return Consumer<Carsprovider>(
            builder: (context, provider, child) {
              return ListView.builder(
                itemCount: provider.carlist.length,
                itemBuilder: (context, index) {
                  final cars = provider.carlist[index];

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Carsdetails(
                            id: cars.id,
                            delivery: widget.firstlocation,
                            receive: widget.secondlocation,
                            num: widget.numb,
                          ),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Container(height: 10),
                        Card(
                          elevation: 10,
                          color: Color.fromRGBO(115, 138, 119, 1),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Container(
                                  padding: EdgeInsets.only(right: 10),
                                  width: 130,
                                  child: Hero(
                                    tag: cars.id,
                                    child: cars.url.isURL
                                        ? Image.network(
                                            cars.url,
                                            fit: BoxFit.fill,
                                          )
                                        : Icon(Icons.car_crash, size: 75),
                                  ),
                                ),
                              ),

                              Expanded(
                                flex: 3,
                                child: Column(
                                  //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    SizedBox(height: 10),
                                    Text(
                                      cars.name,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Divider(color: Colors.white),
                                    Container(
                                      width: 200,
                                      child: Text(
                                        cars.modle,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                        softWrap: true,
                                        overflow: TextOverflow.fade,
                                        textAlign: TextAlign.justify,
                                        maxLines: 3,
                                      ),
                                    ),
                                    Divider(color: Colors.white),
                                    Text(
                                      "\$${cars.price}",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 18,
                                      ),
                                    ),
                                    SizedBox(height: 13),
                                  ],
                                ),
                              ),
                            ],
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
