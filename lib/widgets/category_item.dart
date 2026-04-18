import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String image;

  CategoryItem({required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.grey.shade200, blurRadius: 8)
            ],
          ),
          padding: EdgeInsets.all(10),
          child: Image.asset(image),
        ),
        SizedBox(height: 6),
        Text(title, style: TextStyle(fontWeight: FontWeight.w500))
      ],
    );
  }
}