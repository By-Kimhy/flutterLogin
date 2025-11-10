import 'package:flutter/material.dart';

myBuildButton(String title, Color inputBGColor, Color txtColor) {
  return Container(
    width: 100,
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: inputBGColor,
      border: Border.all(color: Colors.green),
      borderRadius: BorderRadius.circular(10),
    ),
    alignment: Alignment.center,
    child: Text("$title", style: TextStyle(color: txtColor)),
  );
}
