import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/currency.dart';
import 'payment_screen.dart';
import '../widgets/bakery_background.dart';

class CheckoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Checkout"),
        backgroundColor: Colors.brown,
      ),
      body: BakeryBackground(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [

              // ADDRESS
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.brown),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text("Deliver to: Home\nChennai - 600001"),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 15),

              // ORDER LIST
              Expanded(
                child: ListView(
                  children: provider.cart.entries.map((entry) {
                    final product = entry.key;
                    final qty = entry.value;

                    return Card(
                      child: ListTile(
                        leading: Image.asset(product.image, width: 50),
                        title: Text(product.name),
                        subtitle: Text("Qty: $qty"),
                        trailing:
                            Text(Currency.inr(product.price * qty)),
                      ),
                    );
                  }).toList(),
                ),
              ),

              Divider(),

              // TOTAL
              Text(
                "Total: ${Currency.inr(provider.totalPrice)}",
                style: TextStyle(fontSize: 18),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentScreen(),
                    ),
                  );
                },
                child: Text("Proceed to Payment"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}