import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../bottomNavigation/category_view.dart';
import '../bottomNavigation/favorite_view.dart';
import '../bottomNavigation/home.dart';
import '../bottomNavigation/setting_view.dart';
import 'drawer/buildDrawer.dart';

class HomeViews extends StatefulWidget {
  String routeName = "/homepage";

  @override
  State<HomeViews> createState() => _HomeViewsState();
}

class _HomeViewsState extends State<HomeViews> {
  int index = 0;
  var _page = [Home(), FavoriteView(), CategoryView(), SettingView()];

  _logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('token');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: index == 0 ? Drawer(child: myDrawer(context)) : null,
      appBar: index == 0
          ? AppBar(
              actions: [
                Icon(Icons.search_rounded),
                SizedBox(width: 10),
                InkWell(
                  onTap: (){
                    
                  },
                  child:Icon(Icons.notifications),
                ),
                
                SizedBox(width: 10),
              ],
            )
          : null,
      body: _page[index],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.red,
        // showUnselectedLabels: true,
        currentIndex: index,
        onTap: (int newIndex) {
          index = newIndex;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Category",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }
}
