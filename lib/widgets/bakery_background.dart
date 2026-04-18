import 'package:flutter/material.dart';

class BakeryBackground extends StatelessWidget {
  final Widget child;

  const BakeryBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [

        // 🎨 BACKGROUND COLOR
        Container(
          color: isDark ? Color(0xFF1E1E1E) : Color(0xFFFFF6F2),
        ),

        // 🍩 STICKERS (AUTO ADAPT DARK MODE)
        Positioned(
          top: 40,
          left: -20,
          child: Opacity(
            opacity: isDark ? 0.05 : 0.15,
            child: Image.asset("assets/images/sticker_cake.png", width: 120),
          ),
        ),
        Positioned(
          top: 200,
          right: -30,
          child: Opacity(
            opacity: isDark ? 0.05 : 0.15,
            child: Image.asset("assets/images/sticker_donut.png", width: 140),
          ),
        ),
        Positioned(
          bottom: 100,
          left: -30,
          child: Opacity(
            opacity: isDark ? 0.05 : 0.12,
            child: Image.asset("assets/images/sticker_cookie.png", width: 130),
          ),
        ),
        Positioned(
          bottom: -20,
          right: -20,
          child: Opacity(
            opacity: isDark ? 0.05 : 0.12,
            child: Image.asset("assets/images/sticker_cupcake.png", width: 150),
          ),
        ),

        // 📱 PAGE CONTENT
        child,
      ],
    );
  }
}