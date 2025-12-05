import 'package:flutter/material.dart';

class MyRoute {
  static final GlobalKey<NavigatorState> navigatkay =
      GlobalKey<NavigatorState>();
  static void NajmgoBage(String routename, {Object? argument}) {
    navigatkay.currentState!.pushNamed(routename, arguments: argument);
  }

  static void najmBack([dynamic resulte]) {
    navigatkay.currentState!.pop(resulte);
  }
}
