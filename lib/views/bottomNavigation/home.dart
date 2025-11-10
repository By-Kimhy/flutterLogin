import 'package:flutter/material.dart';
import 'package:practice1/services/product_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../model/product_model.dart';
import '../product_parts/build_banner_homepage.dart';
import '../product_parts/build_list_category.dart';
import '../product_parts/build_list_product.dart';
import '../product_parts/build_title.dart';

class Home extends StatefulWidget {
  String routeName = "/home";
  @override
  State<Home> createState() => _HomeState();
}


class _HomeState extends State<Home> {
  final ProductService _productService = ProductService();
  List<Product> lstProduct = [];
  ///////////////////////////////////////////////
  @override
  void initState() {
    // TODO: implement initState
    fetchProductData();
    super.initState();
  }

  Future<void> fetchProductData() async {
    lstProduct = await _productService.FetchProduct();
    setState(() {});
  }

  ////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: buildBanner(),
          ),
          buildTitle("Shop By Category"),
          buildListCategory(lstProduct),
          buildTitle("Best Offers"),
          buildListProduct(context, lstProduct),
          buildTitle("New Product"),
          buildListProduct(context, lstProduct),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
