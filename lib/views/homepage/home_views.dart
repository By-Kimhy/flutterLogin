import 'package:flutter/material.dart';
import 'package:practice1/bottomNavigation/category_view.dart';
import 'package:practice1/bottomNavigation/favorite_view.dart';
import 'package:practice1/bottomNavigation/home.dart';
import 'package:practice1/bottomNavigation/setting_view.dart';

class HomeViews extends StatefulWidget {
  String routeName = "/homepage";

  @override
  State<HomeViews> createState() => _HomeViewsState();
}

class _HomeViewsState extends State<HomeViews> {
  int index = 0;
  var _page = [Home(), FavoriteView(), CategoryView(), SettingView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: index == 1 ? Drawer() : null,
      appBar: index == 1 ? AppBar(title: Text("Home")) : null,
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
