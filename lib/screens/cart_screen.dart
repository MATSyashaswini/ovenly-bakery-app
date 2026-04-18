import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'checkout_screen.dart';
import '../widgets/bakery_background.dart'; // ✅ ADD THIS

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    // 🛒 EMPTY CART UI
    if (provider.cart.isEmpty) {
      return BakeryBackground(
        child: Center(
          child: Text(
            "Cart is empty 🛒",
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    // 🛒 CART WITH ITEMS
    return BakeryBackground(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(10),
              children: provider.cart.entries.map((entry) {
                final product = entry.key;
                final qty = entry.value;

                return Container(
                  margin: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(product.image, width: 50),
                    ),
                    title: Text(product.name),
                    subtitle: Text("₹${product.price}  x $qty"),
                  ),
                );
              }).toList(),
            ),
          ),

          // 🔥 CHECKOUT BUTTON
          Padding(
            padding: EdgeInsets.all(10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CheckoutScreen()),
                );
              },
              child: Text("Proceed to Checkout"),
            ),
          )
        ],
      ),
    );
  }
}