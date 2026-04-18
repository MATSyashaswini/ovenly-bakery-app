import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/app_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  ProductDetailScreen({required this.product});

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {

  int quantity = 1;
  String selectedWeight = "1 Kg";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final product = widget.product;

    return Scaffold(
      body: Column(
        children: [

          // ================= IMAGE =================
          Stack(
            children: [
              Hero(
                tag: product.id,
                child: Image.asset(
                  product.image,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // ✅ UPDATED BACK BUTTON (MODERN UI)
              Positioned(
                top: 40,
                left: 15,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                        )
                      ],
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // ================= DETAILS =================
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(25)),
                  color: Theme.of(context).cardColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      product.name,
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 5),

                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange),
                        Text(" 4.8"),
                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      "₹${product.price}",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      product.recipe.isNotEmpty
                          ? product.recipe
                          : "Delicious freshly baked item made with love ❤️",
                    ),

                    SizedBox(height: 15),

                    // ================= INGREDIENTS =================
                    if (product.ingredients.isNotEmpty) ...[
                      Text(
                        "Ingredients",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),

                      Wrap(
                        spacing: 8,
                        children: product.ingredients.map((item) {
                          return Chip(
                            label: Text(item),
                            backgroundColor: Colors.brown.shade100,
                          );
                        }).toList(),
                      ),

                      SizedBox(height: 15),
                    ],

                    // ================= WEIGHT =================
                    Text("Select Weight",
                        style: TextStyle(fontWeight: FontWeight.bold)),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        weightChip("0.5 Kg"),
                        weightChip("1 Kg"),
                        weightChip("2 Kg"),
                      ],
                    ),

                    SizedBox(height: 15),

                    // ================= QUANTITY =================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Text("Quantity",
                            style: TextStyle(fontWeight: FontWeight.bold)),

                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.remove_circle_outline),
                              onPressed: () {
                                if (quantity > 1) {
                                  setState(() => quantity--);
                                }
                              },
                            ),
                            Text("$quantity", style: TextStyle(fontSize: 18)),
                            IconButton(
                              icon: Icon(Icons.add_circle_outline),
                              onPressed: () {
                                setState(() => quantity++);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    // ================= DELIVERY =================
                    Row(
                      children: [
                        Icon(Icons.local_shipping, color: Colors.green),
                        SizedBox(width: 5),
                        Text("Free Delivery in 30-45 mins"),
                      ],
                    ),

                    SizedBox(height: 20),

                    // ================= ADD TO CART =================
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                        minimumSize: Size(double.infinity, 50),
                      ),
                      onPressed: () {
                        for (int i = 0; i < quantity; i++) {
                          provider.addToCart(product);
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Added to cart 🛒")),
                        );
                      },
                      child: Text("Add to Cart"),
                    ),

                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // ================= WEIGHT CHIP =================
  Widget weightChip(String text) {
    final isSelected = selectedWeight == text;

    return GestureDetector(
      onTap: () {
        setState(() => selectedWeight = text);
      },
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.brown : Colors.brown.shade100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}