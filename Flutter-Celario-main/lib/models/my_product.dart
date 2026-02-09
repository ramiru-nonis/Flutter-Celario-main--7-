import 'product.dart';

class MyProduct {
  static List<Product> allProducts = [
    Product(
      id: 1,
      name: 'Smartphone',
      description: 'A high-end smartphone with a great camera.',
      price: 1199.99,
      image: 'assets/smartphone_pictures/smartphone.jpeg',
      category: 'Smartphone',
      quantity: 1,
    ),
    Product(
      id: 2,
      name: 'Laptop',
      description: 'A powerful laptop for all your computing needs.',
      price: 899.99,
      image: 'assets/laptop_pictures/laptop.jpeg',
      category: 'Laptop',
      quantity: 1,
    ),
    Product(
      id: 3,
      name: 'Headphones',
      description: 'Noise-cancelling over-ear headphones.',
      price: 149.99,
      image: 'assets/headphone_pictures/headphone.jpeg',
      category: 'Headphones',
      quantity: 1,
    ),
    Product(
      id: 4,
      name: 'Smartwatch',
      description: 'A smartwatch with fitness tracking features.',
      price: 249.99,
      image: 'assets/smartwatch_pictures/smartwatch.jpeg',
      category: 'Smartwatch',
      quantity: 1,
    ),
    Product(
      id: 5,
      name: 'Tablet',
      description: 'A lightweight tablet for on-the-go use.',
      price: 329.99,
      image: 'assets/tablet_pictures/tablet.jpeg',
      category: 'Tablet',
      quantity: 1,
    ),
  ];

  static List<Product> smartphoneList = [
    Product(
      id: 1,
      name: 'Smartphone',
      description: 'A high-end smartphone with a great camera.',
      price: 1199.99,
      image: 'assets/smartphone_pictures/smartphone.jpeg',
      category: 'Smartphone',
      quantity: 1,
    ),
  ];

  static List<Product> laptopList = [
    Product(
      id: 2,
      name: 'Laptop',
      description: 'A powerful laptop for all your computing needs.',
      price: 899.99,
      image: 'assets/laptop_pictures/laptop.jpeg',
      category: 'Laptop',
      quantity: 1,
    ),
  ];

  static List<Product> headphoneList = [
    Product(
      id: 3,
      name: 'Headphones',
      description: 'Noise-cancelling over-ear headphones.',
      price: 149.99,
      image: 'assets/headphone_pictures/headphone.jpeg',
      category: 'Headphones',
      quantity: 1,
    ),
  ];

  static List<Product> smartwatchList = [
    Product(
      id: 4,
      name: 'Smartwatch',
      description: 'A smartwatch with fitness tracking features.',
      price: 249.99,
      image: 'assets/smartwatch_pictures/smartwatch.jpeg',
      category: 'Smartwatch',
      quantity: 1,
    ),
  ];

  static List<Product> tabletList = [
    Product(
      id: 5,
      name: 'Tablet',
      description: 'A lightweight tablet for on-the-go use.',
      price: 329.99,
      image: 'assets/tablet_pictures/tablet.jpeg',
      category: 'Tablets',
      quantity: 1,
    ),
  ];
}
