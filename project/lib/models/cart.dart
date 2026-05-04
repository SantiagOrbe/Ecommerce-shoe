import 'package:flutter/material.dart';
import 'package:project/models/shoe.dart';

class Cart extends ChangeNotifier{
  //list of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Air Jordan',
      price: '236',
      description: "Iconic, premium sneakers that combine standout style with basketball.",
      imagePath: 'assets/images/airjordan2.png'
    ),
    Shoe(
      name: 'Kyrie 2',
      price: '210',
      description: "Modern, lightweight sneakers perfect for everyday wear.",
      imagePath: 'assets/images/kyrie22.png'
    ),
    Shoe(
      name: 'Anta',
      price: '164',
      description: "High-performance sneakers known for their comfort and durability.",
      imagePath: 'assets/images/anta2.png'
    ),
    Shoe(
      name: 'KD trey',
      price: '236',
      description: "Comfortable and versatile shoes ideal for walking or training.",
      imagePath: 'assets/images/kedtrey2.png'
    ),
  ];
  
  // List of items in user cart
  List<Shoe> userCart = [];

  //get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }
  //get cart
  List<Shoe> getUserCart() {
    return userCart;
  }
  //add items to cart
  void addItemToCart(Shoe shoe){
    userCart.add(shoe);
    notifyListeners();
  }
  //remove items from cart
  void removeItemsFromCart(Shoe shoe){
    userCart.remove(shoe);
    notifyListeners();
  }
}

