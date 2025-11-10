import 'package:flutter/material.dart';

buildBanner() {
  return Container(
    // margin: EdgeInsets.symmetric(horizontal: 10),
    height: 200,
    clipBehavior: Clip.hardEdge,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
    child: Image.network(
      "https://www.chipmong.com/wp-content/uploads/2020/04/1.Chip-Mong-Mall.jpg",
      fit: BoxFit.cover,
    ),
  );
}
