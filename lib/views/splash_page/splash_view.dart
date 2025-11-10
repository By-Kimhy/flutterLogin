import 'package:flutter/material.dart';
import 'package:practice1/views/homepage/main_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../login/login_view.dart';

class SplashView extends StatefulWidget {
  String routeName = "/space_page";

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    // TODO: implement initState
    _checkToken();
    super.initState();
  }

  

  _checkToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var result=prefs.getString('token');
    print("Checking token...");
    print("Token value: $result");
    Future.delayed(const Duration(seconds: 5), () {
      if(result==null){
        Navigator.pushReplacementNamed(context, LoginPage().routeName);
      }else{
        Navigator.pushReplacementNamed(context, HomeViews().routeName);

      }
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
              ),
              width: 250,
              child: Image.asset("assets/logo.png", fit: BoxFit.contain),
            ),
          ],
        ),
      ),
    );
  }
}
