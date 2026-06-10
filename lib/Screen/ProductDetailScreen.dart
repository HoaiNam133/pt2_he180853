import 'package:flutter/material.dart';
import 'package:pt2_he180853/Entities/Product.dart';
import 'package:pt2_he180853/Widgets/BottomBar.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Chi tiết sản phẩm"),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                height: 300,
                child: Image.asset(product.image, fit: BoxFit.cover,),
              ),
              SizedBox(height: 20),
              Text(
                product.name,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,),
              ),
              SizedBox(height: 10),
              Text("Giá: ${product.price}", style: TextStyle(fontSize: 18,),
              ),
              SizedBox(height: 10),
              Text("Giảm giá: ${product.discountPercen}%", style: TextStyle(fontSize: 18,),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber,),
                  SizedBox(width: 5),
                  Text(product.starNumber.toString(), style: TextStyle(fontSize: 18,),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text("Description", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,),
              ),
              SizedBox(height: 10),
              Text("Description", textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Bottombar(),
    );
  }
}