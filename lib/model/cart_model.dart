import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier{
  final _shopItems = [
    ["Avocado", "4.00","lib/images/avocado.jpg", Colors.green],
    ["Banana", "1.00","lib/images/banana.jpg", Colors.yellow],
    ["Orange", "3.00","lib/images/orange.jpg", Colors.orange],
    ["Apple", "2.00","lib/images/apple.jpg", Colors.red],
  ];

  // List of cart items

  List _cartItems = [];

  get shopItems => _shopItems;
  get cartItems => _cartItems;

  // add item to cart

  void addItemToCart(int index){
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(int index){
    _cartItems.removeAt(index);
    notifyListeners();
  }

  // calculate total price
  String calculateTotal(){
    double total = 0.0;
    for(var item in _cartItems){
      total += double.parse(item[1]);
    }
    return total.toStringAsFixed(2);
  }
}