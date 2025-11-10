import 'package:flutter/material.dart';
import 'package:practice1/model/product_model.dart';

import '../product_detail/product_detail.dart';

/////////////////////////////////////////////////////////////
buildListProduct(BuildContext context, List<Product> lst) {
  return Container(
    height: 200,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: lst.length,
      itemBuilder: (context, index) {
        return buildProductItem(context, lst[index]);
      },
    ),
  );
}

/////////////////////////////////////////////////////////////
buildProductItem(BuildContext context, Product product) {
  return InkWell(
    onTap: () {
      Navigator.pushNamed(
        context,
        ProductDetailView().routeName,
        arguments: {"id": product.id},
      );
    },
    child: Container(
      margin: EdgeInsets.only(left: 15, top: 5, bottom: 5),
      height: 200,
      width: 150,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 2,
            spreadRadius: 2,
            offset: Offset(1, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              Image.network(
                "${product.image}",
                fit: BoxFit.contain,
                width: double.infinity,
                height: 100,
              ),
              Positioned(
                right: 5,
                top: 5,
                child: Icon(Icons.favorite_outline, color: Colors.red),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            children: [
              SizedBox(width: 5),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
            ],
          ),

          Padding(
            padding: EdgeInsets.only(left: 5),
            child: Text(
              "${product.title}",
              style: TextStyle(fontSize: 18),
              maxLines: 1,
              // overflow: TextOverflow.ellipsis,
            ),
          ),

          Row(
            children: [
              SizedBox(width: 5),
              Text(
                "\$ ${product.price}",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              Spacer(),
              Icon(Icons.shopping_cart_outlined),
              SizedBox(width: 5),
            ],
          ),
        ],
      ),
    ),
  );
}
