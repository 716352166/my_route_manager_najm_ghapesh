import 'package:flutter/material.dart';
import 'package:my_route_manager_najm_ghapesh/constractor.dart';
import 'package:my_route_manager_najm_ghapesh/core/my_route.dart';
import 'package:my_route_manager_najm_ghapesh/homepage.dart';
import 'package:my_route_manager_najm_ghapesh/scandpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: MyRoute.navigatkay,
      routes: {
        App_route.homepage: (_) => Hompage(),
        App_route.scandpage: (_) => Scandpage(),
      },
      initialRoute: App_route.homepage,
    );
  }
}
