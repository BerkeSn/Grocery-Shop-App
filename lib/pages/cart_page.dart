import 'package:flutter/material.dart';
import 'package:ornek_proje/model/cart_model.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Cart')),
      body: Consumer<CartModel>(
        builder: (context, value, child) {
          return Column(
            children: [
              // List of cart items
              Expanded(
                child: ListView.builder(
                  itemCount: value.cartItems.length,
                  padding: EdgeInsets.all(12),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListTile(
                          title: Text(value.cartItems[index][0]),
                          leading: Image.asset(
                            value.cartItems[index][2],
                            height: 36,
                          ),
                          subtitle: Text('\$' + value.cartItems[index][1]),
                          trailing: IconButton(
                            onPressed: ()=> Provider.of<CartModel>(context, listen: false).removeItemFromCart(index),
                            icon: Icon(Icons.delete))
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Total price
              Padding(
                padding: const EdgeInsets.all(36.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.green[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child:Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Total Price', style: TextStyle(fontSize: 16),),
                          Text('\$' + value.calculateTotal(), style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),)
                        ],
                      ),
                    ],
                  ),
                ),
              )

            ],
          );
        },
      ),
    );
  }
}
