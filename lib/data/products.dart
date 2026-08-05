import '../models/product.dart';
import 'categories.dart';

final products = [
  // ================= PHONE =================
  Product(
    id: 1,
    name: 'iPhone 16 Pro',
    description: 'Apple Smartphone',
    price: 1299,
    image: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab',
    stock: 20,
    rating: 4.9,
    category: categories[0],
  ),

  Product(
    id: 2,
    name: 'Samsung Galaxy S25',
    description: 'Samsung Flagship Smartphone',
    price: 1099,
    image: 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf',
    stock: 15,
    rating: 4.8,
    category: categories[0],
  ),

  // ================= LAPTOP =================
  Product(
    id: 3,
    name: 'MacBook Pro M4',
    description: 'Apple Professional Laptop',
    price: 1999,
    image: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
    stock: 10,
    rating: 4.9,
    category: categories[1],
  ),

  Product(
    id: 4,
    name: 'Dell XPS 15',
    description: 'Premium Windows Laptop',
    price: 1499,
    image: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45',
    stock: 12,
    rating: 4.7,
    category: categories[1],
  ),

  // ================= TABLET =================
  Product(
    id: 5,
    name: 'iPad Pro',
    description: 'Apple Tablet M4',
    price: 999,
    image: 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0',
    stock: 18,
    rating: 4.8,
    category: categories[2],
  ),

  Product(
    id: 6,
    name: 'Samsung Galaxy Tab S10',
    description: 'Android Tablet',
    price: 799,
    image: 'https://images.unsplash.com/photo-1587033411391-5d9e51cce126',
    stock: 14,
    rating: 4.6,
    category: categories[2],
  ),

  // ================= WATCH =================
  Product(
    id: 7,
    name: 'Apple Watch Ultra',
    description: 'Smart Fitness Watch',
    price: 799,
    image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
    stock: 25,
    rating: 4.9,
    category: categories[3],
  ),

  Product(
    id: 8,
    name: 'Galaxy Watch 8',
    description: 'Samsung Smart Watch',
    price: 399,
    image:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&q=80',
    stock: 20,
    rating: 4.7,
    category: categories[3],
  ),

  // ================= FASHION =================
  Product(
    id: 9,
    name: 'Premium T-Shirt',
    description: 'Cotton Fashion Shirt',
    price: 25,
    image: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab',
    stock: 50,
    rating: 4.5,
    category: categories[4],
  ),

  Product(
    id: 10,
    name: 'Leather Jacket',
    description: 'Stylish Jacket',
    price: 150,
    image: 'https://images.unsplash.com/photo-1551028719-00167b16eac5',
    stock: 30,
    rating: 4.6,
    category: categories[4],
  ),

  // ================= SHOES =================
  Product(
    id: 11,
    name: 'Nike Air Max',
    description: 'Running Shoes',
    price: 120,
    image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
    stock: 40,
    rating: 4.8,
    category: categories[5],
  ),

  Product(
    id: 12,
    name: 'Adidas Ultraboost',
    description: 'Sport Shoes',
    price: 180,
    image: 'https://images.unsplash.com/photo-1608231387042-66d1773070a5',
    stock: 35,
    rating: 4.7,
    category: categories[5],
  ),

  // ================= FOOD =================
  Product(
    id: 13,
    name: 'Pizza',
    description: 'Italian Cheese Pizza',
    price: 15,
    image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591',
    stock: 100,
    rating: 4.8,
    category: categories[6],
  ),

  Product(
    id: 14,
    name: 'Burger',
    description: 'Beef Burger',
    price: 10,
    image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd',
    stock: 80,
    rating: 4.7,
    category: categories[6],
  ),

  // ================= DRINK =================
  Product(
    id: 15,
    name: 'Coca Cola',
    description: 'Soft Drink',
    price: 2,
    image: 'https://images.unsplash.com/photo-1629203851122-3726ecdf080e',
    stock: 200,
    rating: 4.5,
    category: categories[7],
  ),

  Product(
    id: 16,
    name: 'Orange Juice',
    description: 'Fresh Orange Drink',
    price: 5,
    image: 'https://images.unsplash.com/photo-1600271886742-f049cd451bba',
    stock: 120,
    rating: 4.6,
    category: categories[7],
  ),
];


final popularProducts = products
    .where((product) => product.rating >= 4.8)
    .toList();