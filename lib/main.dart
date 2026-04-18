import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/app_provider.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: Consumer<AppProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: ThemeData(
              brightness: Brightness.light,
              primaryColor: Colors.brown,
              colorScheme: ColorScheme.light(
                primary: Colors.brown,
                onPrimary: Colors.white,
              ),

              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white, // ✅ TEXT FIX
                ),
              ),
            ),

            darkTheme: ThemeData(
              brightness: Brightness.dark,
              primaryColor: Colors.brown,
              colorScheme: ColorScheme.dark(
                primary: Colors.brown,
                onPrimary: Colors.white,
              ),

              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white, // ✅ TEXT FIX
                ),
              ),
            ),

            themeMode: provider.isDark ? ThemeMode.dark : ThemeMode.light,

            home: SplashScreen(),
          );
        },
      ),
    );
  }
}