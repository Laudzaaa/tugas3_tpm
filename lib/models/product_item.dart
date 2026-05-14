import 'package:flutter/material.dart';

class ProductItem {
  const ProductItem({
    required this.name,
    required this.description,
    required this.price,
    required this.icon,
  });

  final String name;
  final String description;
  final double price;
  final IconData icon;
}
