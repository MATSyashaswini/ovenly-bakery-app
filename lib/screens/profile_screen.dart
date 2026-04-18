import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'login_screen.dart';
import '../widgets/bakery_background.dart'; // ✅ ADD

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    if (!provider.isLoggedIn) {
      return LoginScreen();
    }

    final isDark = provider.isDark;

    return Scaffold(
      backgroundColor: Colors.transparent, // ✅ CHANGE

      body: BakeryBackground( // ✅ WRAP
        child: SafeArea(
          child: Column(
            children: [

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.brown,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 50, color: Colors.brown),
                    ),

                    SizedBox(height: 10),

                    Text(
                      provider.userName ?? "User",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      provider.userEmail ?? "",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  children: [

                    profileTile(Icons.shopping_bag, "My Orders"),
                    profileTile(Icons.location_on, "Saved Addresses"),
                    profileTile(Icons.favorite, "Wishlist"),
                    profileTile(Icons.settings, "Settings"),

                    SizedBox(height: 20),

                    SwitchListTile(
                      title: Text("Dark Mode"),
                      value: provider.isDark,
                      onChanged: (val) {
                        provider.toggleTheme();
                      },
                    ),

                    SizedBox(height: 20),

                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        provider.logout();
                      },
                      icon: Icon(Icons.logout, color: Colors.white),
                      label: Text(
                        "Logout",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget profileTile(IconData icon, String title) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.brown),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}