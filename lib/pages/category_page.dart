import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  final String title; // "Salad" or "Cake" or whatever was tapped

  const CategoryPage({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title), // shows whatever was passed in
      ),
    );
  }
}