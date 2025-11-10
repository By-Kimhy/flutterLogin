import 'package:flutter/material.dart';

import '../../model/product_model.dart';
import '../../myOwnWidget/btn.dart';
import '../../services/product_service.dart';
import '../product_parts/build_list_product.dart';
import '../product_parts/build_title.dart';

class ProductDetailView extends StatefulWidget {
  String routeName = "/product_detail";
  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  final ProductService _productService = ProductService();
  Product? selectedProduct;
  List<Product> lstProduct = [];
  int? id;
  //////////////////////////////////////////
  @override
  void didChangeDependencies() {
    var data = ModalRoute.of(context)!.settings.arguments as Map;
    id = data["id"];
    fetchproductById(id);
    super.didChangeDependencies();
  }

  Future<Product?> fetchproductById(int? id) async {
    selectedProduct = await _productService.FetchProductById(id);
    lstProduct = await _productService.FetchProduct();
    setState(() {});
  }

  ////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Your custom back button logic here
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Text("Detail", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Stack(
            children: [
              Icon(Icons.shopping_cart),
              Positioned(
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    "2",
                    style: TextStyle(fontSize: 9, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
        ],
      ),
      body: selectedProduct == null
          ? Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                _buildBanner(selectedProduct!),
                _buildTitleLocal(selectedProduct!),
                _buildDesc("Description", selectedProduct!),
                buildTitle("Related Products"),
                buildListProduct(context, lstProduct),
                SizedBox(height: 20),
              ],
            ),
    );
  }
}

///////////////////////////////////////////
_buildBanner(Product product) {
  return Container(
    height: 250,
    child: Image.network("${product.image}", fit: BoxFit.contain),
  );
}

///////////////////////////////////////////
_buildTitleLocal(Product product) {
  double starSize = 20.0;
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    child: Column(
      children: [
        ////////////////////////////////////////
        Row(
          children: [
            Container(
              width: 350,
              child: Text(
                maxLines: 3,
                "${product.title}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Spacer(),
            Icon(Icons.favorite_border),
          ],
        ),
        ////////////////////////////////////////
        SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            SizedBox(width: 10),
            Text("(4.6)", style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
        ////////////////////////////////////////
        SizedBox(height: 10),
        Row(
          children: [
            Text(
              "\$ ${product.price}",
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Spacer(),
            myBuildButton("Add to Cart", Colors.white, Colors.green),
            SizedBox(width: 10),
            myBuildButton("Buy Now", Colors.green, Colors.white),
          ],
        ),
        Divider(height: 25),
      ],
    ),
  );
}

///////////////////////////////////////////
_buildDesc(String txtTitle, Product product) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$txtTitle",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        SizedBox(height: 15),
        Text(
          "${product.description}",
          style: TextStyle(fontSize: 15),
          textAlign: TextAlign.justify,
        ),
      ],
    ),
  );
}
