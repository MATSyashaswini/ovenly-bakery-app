import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/currency.dart';
import 'order_success_screen.dart';
import '../widgets/bakery_background.dart'; // ✅ ADD THIS

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = "COD";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Payment"),
        backgroundColor: Colors.brown,
      ),

      // ✅ UPDATED BODY WITH BACKGROUND
      body: BakeryBackground(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 💳 PAYMENT METHODS
              Text(
                "Select Payment Method",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              paymentTile("Cash on Delivery", "COD"),
              paymentTile("UPI / Google Pay", "UPI"),
              paymentTile("Credit / Debit Card", "CARD"),

              SizedBox(height: 20),

              Divider(),

              // 💰 TOTAL
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    Currency.inr(provider.totalPrice),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                ],
              ),

              Spacer(),

              // 🔥 PAY BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () {
                  provider.clearCart(); // ✅ MAKE SURE THIS EXISTS

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderSuccessScreen(),
                    ),
                  );
                },
                child: Text(
                  "Pay ${Currency.inr(provider.totalPrice)}",
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // 💳 PAYMENT TILE
  Widget paymentTile(String title, String value) {
    return RadioListTile(
      value: value,
      groupValue: selectedMethod,
      activeColor: Colors.brown,
      title: Text(title),
      onChanged: (val) {
        setState(() => selectedMethod = val.toString());
      },
    );
  }
}