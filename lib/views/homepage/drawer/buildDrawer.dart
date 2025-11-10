import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../login/login_view.dart';

_logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('token');
}

myDrawer(BuildContext context) {
  return Column(
    children: [
      Container(
        width: double.infinity,
        padding: EdgeInsets.only(top: 40.0, bottom: 20.0),
        decoration: BoxDecoration(color: Colors.white),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 40, // Adjust the size as needed
                backgroundImage: AssetImage("assets/logo.png"),
              ),
            ),
            SizedBox(
              height: 15,
            ), // Add some spacing between the avatar and the name
            Center(
              child: Text(
                "BY KIMHY",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
      // The rest of your Drawer list items
      Padding(
        padding: EdgeInsets.only(left: 30),
        child: ListTile(
          leading: Icon(Icons.person),
          title: Text('Profile', style: TextStyle(fontWeight: FontWeight.bold)),
          onTap: () {
            // Handle Profile tap
            Navigator.pop(context);
          },
        ),
      ),
      Divider(height: 1, color: Colors.grey),
      Padding(
        padding: EdgeInsets.only(left: 30),
        child: ListTile(
          leading: Icon(Icons.favorite_border),
          title: Text(
            'Favorite',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {
            // Handle Favorite tap
            Navigator.pop(context);
          },
        ),
      ),
      Divider(height: 1, color: Colors.grey),
      Padding(
        padding: EdgeInsets.only(left: 30),
        child: ListTile(
          leading: Icon(Icons.settings),
          title: Text('Setting', style: TextStyle(fontWeight: FontWeight.bold)),
          onTap: () {
            // Handle Setting tap
            Navigator.pop(context);
          },
        ),
      ),
      Divider(height: 1, color: Colors.grey),
      Padding(
        padding: EdgeInsets.only(left: 30),
        child: ListTile(
          leading: Icon(Icons.logout),
          title: Text(
            'Logout',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {
            // Handle Logout tap
            _logout();
            Navigator.pushReplacementNamed(context, LoginPage().routeName);
          },
        ),
      ),

      Divider(height: 1, color: Colors.grey),
      Spacer(),
      ListTile(
        title: Center(
          child: Text(
            "Version 2.0.1",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ],
  );
}
