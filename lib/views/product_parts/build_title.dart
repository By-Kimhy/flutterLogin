import 'package:flutter/material.dart';

buildTitle(String text) {
  return Container(
    margin: EdgeInsets.all(10),

    child: Row(
      children: [
        Text(text, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        Spacer(),
        Text("See All", style: TextStyle(fontSize: 18)),
      ],
    ),
  );
}
