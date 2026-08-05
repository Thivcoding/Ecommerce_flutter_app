import 'category.dart';

class Product {
  final int id;

  final String name;

  final String description;

  final double price;

  final String image;

  final int stock;

  final double rating;

  final Category category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.stock,
    required this.rating,
    required this.category,
  });
}