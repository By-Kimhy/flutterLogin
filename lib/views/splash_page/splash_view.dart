import 'package:flutter/material.dart';
import 'package:practice1/views/homepage/home_views.dart';

class SplashView extends StatefulWidget {
  String routeName = "/space_page";

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, HomeViews().routeName);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.network(
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAPQpIBC0qb1YGQ5qlZ3x0l7OtwuJOzQHuAw&s",
      ),
    );
  }
}
