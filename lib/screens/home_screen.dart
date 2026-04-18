import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../widgets/product_card.dart';

import 'wishlist_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'category_products_screen.dart';
import '../widgets/cart_bottom_sheet.dart';
import 'search_result_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeContent(),
    WishlistScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void openCartSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Material(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          child: CartBottomSheet(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: _pages[_selectedIndex],

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "theme",
            backgroundColor: Colors.brown.shade300,
            onPressed: () => provider.toggleTheme(),
            child: Icon(Icons.brightness_6),
          ),
          SizedBox(height: 10),

          if (provider.cart.isNotEmpty)
            FloatingActionButton.extended(
              heroTag: "cart",
              backgroundColor: Colors.brown,
              onPressed: () => openCartSheet(context),
              icon: Icon(Icons.shopping_cart),
              label: Text("${provider.cart.length}"),
            ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        backgroundColor: Theme.of(context).cardColor,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Wishlist"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  @override
  _HomeContentState createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> banners = [
    "assets/images/banner1.jpg",
    "assets/images/banner2.jpg",
    "assets/images/banner3.jpg",
  ];

  final List<Map<String, String>> categories = [
    {"name": "Cake", "img": "assets/images/cake1.jpg"},
    {"name": "Cupcake", "img": "assets/images/cupcake.jpg"},
    {"name": "Cookies", "img": "assets/images/cookies.jpg"},
    {"name": "Donut", "img": "assets/images/donuts.jpg"},
    {"name": "Bread", "img": "assets/images/bread.jpg"},
    {"name": "Chocolate", "img": "assets/images/chocolate.jpg"},
  ];

  @override
  void initState() {
    super.initState();
    autoSlide();
  }

  void autoSlide() {
    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;

      _currentPage = (_currentPage + 1) % banners.length;

      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      autoSlide();
    });
  }

  void openCategory(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryProductsScreen(category: category),
      ),
    );
  }

  void openSearch(BuildContext context, String query) {
    final provider = Provider.of<AppProvider>(context, listen: false);

    final result = provider.allProducts.where((p) =>
        p.name.toLowerCase().contains(query.toLowerCase()) ||
        p.category.toLowerCase().contains(query.toLowerCase())).toList();

    if (result.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SearchResultScreen(products: result),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No results found ❌")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [

        // 🌈 BACKGROUND (DARK MODE FIXED)
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [Color(0xFF1E1E1E), Color(0xFF2C2C2C)]
                  : [Color(0xFFFFF4EF), Color(0xFFFFE8E0)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),

        // 🎀 STICKERS
        Positioned(
          top: 50,
          left: -20,
          child: Opacity(
            opacity: 0.1,
            child: Image.asset("assets/images/sticker_cake.png", width: 120),
          ),
        ),
        Positioned(
          bottom: 80,
          right: -20,
          child: Opacity(
            opacity: 0.1,
            child: Image.asset("assets/images/sticker_donut.png", width: 130),
          ),
        ),

        SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Hi ${provider.userName ?? 'User'} 👋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ),
                  ),

                  SizedBox(height: 15),

                  // 🔍 SEARCH
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 10)
                      ],
                    ),
                    child: TextField(
                      onSubmitted: (value) => openSearch(context, value),
                      decoration: InputDecoration(
                        hintText: "Search cakes...",
                        prefixIcon: Icon(Icons.search),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(15),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🎂 BANNER
                  SizedBox(
                    height: 170,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: banners.length,
                      itemBuilder: (_, i) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: DecorationImage(
                              image: AssetImage(banners[i]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 10),

                  // DOTS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      banners.length,
                      (index) => AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 14 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? Colors.brown
                              : Colors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🍰 CATEGORIES
                  Text("Categories",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),

                  SizedBox(height: 10),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: categories.map((cat) {
                        return GestureDetector(
                          onTap: () => openCategory(context, cat["name"]!),
                          child: Container(
                            margin: EdgeInsets.only(right: 12),
                            child: Column(
                              children: [
                                CircleAvatar(
                                  radius: 32,
                                  backgroundImage: AssetImage(cat["img"]!),
                                ),
                                SizedBox(height: 5),
                                Text(cat["name"]!),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🔥 BEST SELLERS
                  Text("🔥 Best Sellers",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),

                  SizedBox(height: 10),

                  SizedBox(
                    height: 220,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.allProducts.length > 4
                          ? 4
                          : provider.allProducts.length,
                      itemBuilder: (_, i) {
                        return Container(
                          width: 160,
                          margin: EdgeInsets.only(right: 10),
                          child:
                              ProductCard(product: provider.allProducts[i]),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20),

                  // 🏆 TOP PICKS
                  Text("Top Picks for you",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),

                  SizedBox(height: 10),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: provider.allProducts.length > 6
                        ? 6
                        : provider.allProducts.length,
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (_, i) {
                      return ProductCard(
                          product: provider.allProducts[i]);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}