import 'package:flutter/material.dart';
import 'package:pt2_he180853/Entities/Product.dart';
import 'package:pt2_he180853/Responsistory/ProductDAO.dart';
import 'package:pt2_he180853/Screen/ProductDetailScreen.dart';
import 'package:pt2_he180853/Widgets/BottomBar.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}
class _ProductScreenState extends State<ProductScreen> {
  List<Product> products = ProductDAO.getAllProduct();
  void searchProduct(String keyword) {
    setState(() {
      if (keyword.isEmpty) {
        products = ProductDAO.getAllProduct();
      } else {
        products = ProductDAO.findProductByName(keyword);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: searchProduct,
              decoration: const InputDecoration(
                hintText: "Search products...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          // Danh sách sản phẩm
          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                Product product = products[index];
                // Giá sau giảm
                double newPrice = product.price - (product.price * product.discountPercen/100);
                return InkWell(
                  onTap: () {Navigator.push(context,
                      MaterialPageRoute(builder: (context) => ProductDetailScreen(product: product,),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      height: 120,
                      padding: const EdgeInsets.all(10),decoration: BoxDecoration(border: Border.all(color: Colors.grey,),
                      borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          // Ảnh sản phẩm
                          SizedBox(
                            width: 80,
                            height: 80,
                            child: Image.asset(product.image, fit: BoxFit.cover,),
                          ),
                          SizedBox(width: 15),
                          // Tên + Giá
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(product.name, style:  TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                // Giá cũ
                                Text("\$${product.price.toStringAsFixed(0)}",
                                  style: TextStyle(decoration: TextDecoration.lineThrough,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 5),
                                // Giá mới
                                Text("\$${newPrice.toStringAsFixed(0)}",
                                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold,fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // % giảm giá
                          Text(
                            "-${product.discountPercen.toInt()}%",
                            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Bottombar(),
    );
  }
}