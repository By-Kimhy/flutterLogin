import 'package:flutter/material.dart';

mylogInButton(
  String title,
  Color inputBGColor,
  Color txtColor,
  var inputWidth,
) {
  return Container(
    height: 45,
    width: inputWidth,
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: inputBGColor,
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(10),
    ),
    alignment: Alignment.center,
    child: Text("$title", style: TextStyle(color: txtColor)),
  );
}
