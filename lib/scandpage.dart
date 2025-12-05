import 'package:flutter/material.dart';
import 'package:my_route_manager_najm_ghapesh/constractor.dart';
import 'package:my_route_manager_najm_ghapesh/core/my_route.dart';

class Scandpage extends StatelessWidget {
  Scandpage({super.key, this.param});
  Map<String, dynamic>? param;
  @override
  Widget build(BuildContext context) {
    var param =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "RouteManager",
          style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                MyRoute.najmBack();
              },
              child: Text("Go to hompage"),
            ),
            SizedBox(height: 20),
            Text("Welcom$param "),
          ],
        ),
      ),
    );
  }
}
