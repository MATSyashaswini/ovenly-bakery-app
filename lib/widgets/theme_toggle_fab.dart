import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ThemeToggleFAB extends StatelessWidget {
  const ThemeToggleFAB({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return FloatingActionButton(
      heroTag: "theme",
      backgroundColor: Colors.brown.shade300,
      onPressed: () => provider.toggleTheme(),
      child: Icon(
        provider.isDark ? Icons.dark_mode : Icons.light_mode,
        color: Colors.white,
      ),
    );
  }
}