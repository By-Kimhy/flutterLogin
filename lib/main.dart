import 'package:flutter/material.dart';
import 'package:practice1/routes/route.dart';
import 'package:practice1/views/homepage/main_view.dart';
import 'package:practice1/views/splash_page/splash_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashView().routeName,
      routes: route,
    );
  }
}
