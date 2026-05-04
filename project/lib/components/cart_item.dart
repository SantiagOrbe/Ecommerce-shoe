import 'package:flutter/material.dart';
import 'package:project/models/cart.dart';
import 'package:project/models/shoe.dart';
import 'package:provider/provider.dart';

class CartItem extends StatelessWidget {
  final Shoe shoe;
  const CartItem({super.key, required this.shoe});

  void removeItemFromCar(BuildContext contex, Shoe shoe){
    Provider.of<Cart>(contex,listen: false).removeItemsFromCart(shoe);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Image.asset(shoe.imagePath),
        title: Text(shoe.name),
        subtitle: Text(shoe.description),
        trailing: IconButton(
          onPressed: () => removeItemFromCar(context,shoe),
          icon: Icon(Icons.delete),
        ),
      ),
    );
  }
}