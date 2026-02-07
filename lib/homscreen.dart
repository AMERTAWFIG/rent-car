import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:rent_car/carspage.dart';

class Homscreen extends StatefulWidget {
  const Homscreen({super.key});

  @override
  State<Homscreen> createState() => _HomscreenState();
}

class _HomscreenState extends State<Homscreen> {
  GlobalKey<FormState> formstate1 = GlobalKey();
  GlobalKey<FormState> formstate2 = GlobalKey();
  TextEditingController firstlocation = TextEditingController();
  TextEditingController secoundlocation = TextEditingController();
  TextEditingController numofday = TextEditingController();
  TextEditingController numofday2 = TextEditingController();
  TextEditingController thirdlocation = TextEditingController();
  List<QueryDocumentSnapshot> mylist = [];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          centerTitle: true,
          title: Column(
            children: [
              Container(height: 30),
              Text(
                "wellcom",
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
              Text(
                "Rent a car anytime",
                style: TextStyle(color: Colors.white, fontSize: 29),
              ),
              Container(height: 30),
            ],
          ),

          bottom: TabBar(
            // indicatorPadding: EdgeInsetsGeometry.zero,
            labelStyle: TextStyle(fontSize: 17),
            //indicatorPadding: EdgeInsetsGeometry.all(1),
            unselectedLabelColor: Colors.white,
            labelColor: Colors.black,
            unselectedLabelStyle: TextStyle(color: Colors.white, fontSize: 17),
            indicator: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            // labelColor: Colors.blue,
            tabs: [
              Tab(child: Text("تسليم مكان مختلف ")),
              Tab(child: Text("تسليم في نفس المكان  ")),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Form(
              key: formstate1,

              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Card(
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter the first location";
                          }
                        },

                        readOnly: true,
                        controller: firstlocation,
                        onTap: () async {
                          final select = await showSearch(
                            context: context,
                            delegate: Mydelegate(),
                          );
                          if (select != null) {
                            firstlocation.text = select;
                          }
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          labelText: "enter the location you want to receive",

                          suffixIcon: Icon(Icons.location_on),
                        ),
                      ),
                    ),
                  ),
                  Container(height: 1),
                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Card(
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter the location you want to recive the car";
                          }
                        },
                        controller: secoundlocation,
                        readOnly: true,
                        onTap: () async {
                          final select2 = await showSearch(
                            context: context,
                            delegate: Mydelegate(),
                          );
                          if (select2 != null) {
                            secoundlocation.text = select2;
                          }
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          labelText: "enter the location you want to receive",

                          suffixIcon: Icon(Icons.location_on),
                        ),
                      ),
                    ),
                  ),
                  Container(height: 1),

                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Card(
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter the num of day";
                          }
                          final x = int.tryParse(value);
                          if (x == null) {
                          } else if (x > 360 || x <= 0) {
                            return "enter correct data";
                          }
                        },
                        controller: numofday,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "how many daies ",

                          suffixIcon: Icon(Icons.weekend),
                        ),
                      ),
                    ),
                  ),
                  Container(height: 1),
                  Center(
                    child: MaterialButton(
                      color: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onPressed: () {
                        if (formstate1.currentState!.validate()) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (BuildContext context) => Carspage(
                                firstlocation: firstlocation.text,
                                secondlocation: secoundlocation.text,
                                numb: int.parse(numofday.text),
                              ),
                            ),
                          );
                        }
                      },

                      child: Text(
                        "استأجر ",
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.white,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Form(
              key: formstate2,

              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.all(15),
                    child: Card(
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter the num of day";
                          }
                        },
                        controller: thirdlocation,
                        readOnly: true,
                        onTap: () async {
                          final select3 = await showSearch(
                            context: context,
                            delegate: Mydelegate(),
                          );
                          if (select3 != null) {
                            thirdlocation.text = select3;
                          }

                          setState(() {});
                        },
                        decoration: InputDecoration(
                          labelText: "enter the location you want to receive",

                          suffixIcon: Icon(Icons.location_on),
                        ),
                      ),
                    ),
                  ),
                  Container(height: 4),

                  Padding(
                    padding: EdgeInsetsGeometry.all(15),
                    child: Card(
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter the location you want to recive the car";
                          }
                          final x = int.tryParse(value);
                          if (x == null) {
                          } else if (x > 360 || x <= 0) {
                            return "enter correct data";
                          }
                        },
                        controller: numofday2,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "how many daies ",

                          suffixIcon: Icon(Icons.weekend),
                        ),
                      ),
                    ),
                  ),

                  Center(
                    child: MaterialButton(
                      color: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onPressed: () {
                        if (formstate2.currentState!.validate()) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (BuildContext context) => Carspage(
                                firstlocation: thirdlocation.text,
                                secondlocation: thirdlocation.text,
                                numb: int.parse(numofday2.text),
                              ),
                            ),
                          );
                        }
                      },
                      child: Text(
                        "استأجر ",
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.white,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//---------------------------------------------------
class Mydelegate extends SearchDelegate {
  List<QueryDocumentSnapshot> mylist = [];
  bool _isDataLoaded = false;

  Future<void> _fetchDataOnce() async {
    if (_isDataLoaded) return;

    QuerySnapshot querysnap = await FirebaseFirestore.instance
        .collection("branches")
        .get();

    mylist = querysnap.docs;
    _isDataLoaded = true;
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: const Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildFilteredList();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return FutureBuilder(
      future: _fetchDataOnce(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !_isDataLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        return _buildFilteredList();
      },
    );
  }

  Widget _buildFilteredList() {
    final filteredList = query.isEmpty
        ? mylist
        : mylist.where((element) {
            final name = element["name"].toString().toLowerCase();
            return name.contains(query.toLowerCase());
          }).toList();

    if (filteredList.isEmpty) {
      return const Center(child: Text("No branches found"));
    }

    return ListView.builder(
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            title: Text(filteredList[index]["name"]),
            subtitle: Text(filteredList[index]["addres"]),
            onTap: () {
              close(context, filteredList[index]["name"]);
            },
          ),
        );
      },
    );
  }
}
