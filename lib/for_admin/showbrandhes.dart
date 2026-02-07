import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:rent_car/forclasses/caritem.dart';

import 'package:rent_car/provider%20folder/branchesprovider.dart';

class Showbrandhes extends StatefulWidget {
  const Showbrandhes({super.key});

  @override
  State<Showbrandhes> createState() => _ShowbrandhesState();
}

class _ShowbrandhesState extends State<Showbrandhes> {
  late Future cars_show;
  @override
  void initState() {
    cars_show = Provider.of<Branchesprovider>(
      context,
      listen: false,
    ).show_branches();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: cars_show,
        builder: (Context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else {
            return Consumer<Branchesprovider>(
              builder: (context, provider, child) {
                return ListView.builder(
                  itemCount: provider.branches.length,
                  itemBuilder: (context, index) {
                    final branch = provider.branches[index];
                    //  provider.showcars_in_branche();
                    List<carsitem> carlist = provider.carlistinbranche;
                    int count = carlist
                        .where((c) => c.branches == branch.name)
                        .length;

                    return ListTile(
                      leading: const Icon(Icons.location_on, color: Colors.red),
                      title: Text(branch.name),
                      subtitle: Text("there is $count of cars"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}










    /*  
     ListView.builder(
      itemCount: branches.length,
      itemBuilder: (context, index) {
        String branchName = branches[index];
        int count = cars.where((c) => c['branch'] == branchName).length;
        return ListTile(
          leading: const Icon(Icons.location_on, color: Colors.red),
          title: Text(branchName),
          subtitle: Text("يوجد به $count سيارات"),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        );
      },
    );
  */

  
