import 'package:flutter/material.dart';
import 'package:my_route_manager_najm_ghapesh/constractor.dart';
import 'package:my_route_manager_najm_ghapesh/core/my_route.dart';

class Hompage extends StatefulWidget {
  const Hompage({super.key});

  @override
  State<Hompage> createState() => _HompageState();
}

final _fromkey = GlobalKey<FormState>();
String name = " ";
int age = 0;

class _HompageState extends State<Hompage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "RouteManager",
          style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Form(
          key: _fromkey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  label: Text("Enter ypur name"),
                  hint: Text("najm"),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Must be enterdname';
                  }
                  return null;
                },
                onSaved: (value) => name = value!,
              ),
              TextFormField(
                decoration: InputDecoration(
                  label: Text("Enter ypur age"),
                  hint: Text("25"),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Must be enterdage';
                  }
                  return null;
                },
                onSaved: (value) => age = int.tryParse(value!) ?? 0,
              ),
              ElevatedButton(
                onPressed: () {
                  if (_fromkey.currentState!.validate()) {
                    _fromkey.currentState!.save();
                    Map<String, dynamic> data = {'name': name, 'age': age};
                    MyRoute.NajmgoBage(App_route.scandpage, argument: data);
                    // Navigator.pushNamed(context, App_route.scandpage);
                  } else {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(" Error! in data")));
                  }
                  // App_route.scand();
                },
                child: Text("Go to scond"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
