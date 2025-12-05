import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartModel extends GetxController {
  //list of items on sale
  final RxList<List<dynamic>> shopItems = <List<dynamic>>[
    ["Avocado", "4.00", "lib/images/avocado.png", Colors.green],
    ["banana", "4.00", "lib/images/banana.png", Colors.yellow],
    ["Chicken", "4.00", "lib/images/chicken.png", Colors.brown],
    ["Water", "4.00", "lib/images/water.png", Colors.blue],
  ].obs;

  //list of cart items
  final RxList<List<dynamic>> cartItems = <List<dynamic>>[].obs;

  //add item to cart
  void addItemToCart(int index) {
    cartItems.add(shopItems[index]);
  }

  //remove item from cart
  void removeItemFromCart(int index) {
    cartItems.removeAt(index);
  }

  //calculate total price
  String calculateTotal() {
    double total = 0;
    for (var item in cartItems) {
      total += double.parse(item[1]);
    }
    return total.toStringAsFixed(2);
  }
}
