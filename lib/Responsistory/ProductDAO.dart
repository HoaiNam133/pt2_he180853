import 'package:pt2_he180853/Entities/Product.dart';

class ProductDAO {
  static List<Product> getAllProduct() {
    return [
      Product(
        id: 1,
        name: "iPhone 15",
        price: 25000000,
        discountPercen: 10,
        starNumber: 4.8,
        image: "assets/images/Anh1.jpg",
      ),
      Product(
        id: 2,
        name: "Samsung S25",
        price: 22000000,
        discountPercen: 15,
        starNumber: 4.5,
        image: "assets/images/Anh2.jpg",
      ),
      Product(
        id: 3,
        name: "MacBook Pro",
        price: 45000000,
        discountPercen: 5,
        starNumber: 4.9,
        image: "assets/images/Anh3.jpg",
      ),
    ];
  }

  static List<Product> findProductByName(String keyword) {
    return getAllProduct().where((product) => product.name.toLowerCase().contains(keyword.toLowerCase())).toList();
  }
}