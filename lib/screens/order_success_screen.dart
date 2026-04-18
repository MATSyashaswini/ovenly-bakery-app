import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../widgets/bakery_background.dart';

class OrderSuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BakeryBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Lottie.asset(
                "assets/animations/success.json",
                height: 200,
              ),

              SizedBox(height: 20),

              Text(
                "Order Placed Successfully 🎉",
                style: TextStyle(fontSize: 20),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: Text("Go Home"),
              )
            ],
          ),
        ),
      ),
    );
  }
}