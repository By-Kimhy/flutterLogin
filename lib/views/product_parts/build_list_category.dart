import 'package:flutter/material.dart';

import '../../model/product_model.dart';

buildListCategory(List<Product> lst) {
  return Container(
    margin: EdgeInsets.only(top: 10, left: 10),
    height: 120,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: lst.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Column(
            children: [
              Container(
                height: 80,
                width: 80,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Image.network(
                  "${lst[index].image}",
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 10),
              Container(
                width: 60,
                child: Text(
                  overflow: TextOverflow.ellipsis,
                  "${lst[index].title}",
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
