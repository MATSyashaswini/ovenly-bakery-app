import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/bakery_background.dart'; // ✅ ADD

class WishlistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      body: BakeryBackground( // ✅ WRAP
        child: provider.wishlist.isEmpty
            ? Center(child: Text("No favorites yet ❤️"))
            : GridView.builder(
                padding: EdgeInsets.all(10),
                itemCount: provider.wishlist.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemBuilder: (_, i) {
                  return ProductCard(product: provider.wishlist[i]);
                },
              ),
      ),
    );
  }
}