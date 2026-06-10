import 'package:flutter/material.dart';

class Bottombar extends StatelessWidget {
  const Bottombar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      //backgroundColor: Colors.green,
      selectedItemColor: Colors.blue,

      items: const [
        BottomNavigationBarItem(label: "Home", icon: Icon(Icons.home, color: Colors.blue,),),
        BottomNavigationBarItem(label: "Product", icon: Icon(Icons.shopping_bag, color: Colors.blue,),),
        BottomNavigationBarItem(label: "Cart", icon: Icon(Icons.shopping_cart, color: Colors.blue,),),
      ],
    );
  }
}