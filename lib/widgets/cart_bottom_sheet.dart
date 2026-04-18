import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../utils/currency.dart';
import '../screens/checkout_screen.dart';
class CartBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Container(
            height: 5,
            width: 50,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          SizedBox(height: 10),

          Text(
            "Your Cart",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Flexible(
            child: provider.cart.isEmpty
                ? Text("Cart is empty 🛒")
                : ListView(
                    shrinkWrap: true,
                    children: provider.cart.entries.map((entry) {
                      final product = entry.key;
                      final qty = entry.value;

                      return ListTile(
                        title: Text(product.name),
                        subtitle: Text("Qty: $qty"),
                        trailing: Text(
                          Currency.inr(product.price * qty), // ✅ FIXED
                        ),
                      );
                    }).toList(),
                  ),
          ),

          SizedBox(height: 10),

          Text(
            "Total: ${Currency.inr(provider.totalPrice)}", // ✅ FIXED
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown,
              minimumSize: Size(double.infinity, 50),
            ),
            onPressed: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CheckoutScreen(),
                ),
              );
            },
            child: Text("Checkout"),
          ),
        ],
      ),
    );
  }
}