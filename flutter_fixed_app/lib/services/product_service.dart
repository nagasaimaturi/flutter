import '../models/product.dart';

class ProductService {
  static final ProductService _instance = ProductService._internal();
  factory ProductService() => _instance;
  ProductService._internal();

  // Mock data for demonstration
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Premium Wireless Headphones',
      description: 'High-quality wireless headphones with noise cancellation and premium sound quality. Perfect for music lovers and professionals.',
      price: 299.99,
      imageUrl: 'https://images.pexels.com/photos/3394650/pexels-photo-3394650.jpeg?auto=compress&cs=tinysrgb&w=500',
      category: 'Electronics',
      images: [
        'https://images.pexels.com/photos/3394650/pexels-photo-3394650.jpeg?auto=compress&cs=tinysrgb&w=500',
        'https://images.pexels.com/photos/1649771/pexels-photo-1649771.jpeg?auto=compress&cs=tinysrgb&w=500',
      ],
      rating: 4.5,
      reviewCount: 128,
      colors: ['Black', 'White', 'Silver'],
      specifications: {
        'Battery Life': '30 hours',
        'Connectivity': 'Bluetooth 5.0',
        'Weight': '250g',
      },
    ),
    Product(
      id: '2',
      name: 'Smart Fitness Watch',
      description: 'Advanced fitness tracking with heart rate monitoring, GPS, and smartphone integration. Track your health and stay connected.',
      price: 199.99,
      imageUrl: 'https://images.pexels.com/photos/437037/pexels-photo-437037.jpeg?auto=compress&cs=tinysrgb&w=500',
      category: 'Electronics',
      rating: 4.3,
      reviewCount: 89,
      colors: ['Black', 'Rose Gold', 'Silver'],
      specifications: {
        'Display': '1.4" AMOLED',
        'Battery': '7 days',
        'Water Resistance': '5ATM',
      },
    ),
    Product(
      id: '3',
      name: 'Designer Leather Jacket',
      description: 'Premium genuine leather jacket with modern styling. Perfect for casual and semi-formal occasions.',
      price: 449.99,
      imageUrl: 'https://images.pexels.com/photos/1124465/pexels-photo-1124465.jpeg?auto=compress&cs=tinysrgb&w=500',
      category: 'Fashion',
      rating: 4.7,
      reviewCount: 156,
      sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      colors: ['Black', 'Brown', 'Tan'],
      specifications: {
        'Material': '100% Genuine Leather',
        'Lining': 'Polyester',
        'Care': 'Professional Clean Only',
      },
    ),
    Product(
      id: '4',
      name: 'Professional Camera',
      description: 'High-resolution DSLR camera perfect for professional photography and videography. Includes multiple lenses and accessories.',
      price: 1299.99,
      imageUrl: 'https://images.pexels.com/photos/90946/pexels-photo-90946.jpeg?auto=compress&cs=tinysrgb&w=500',
      category: 'Electronics',
      rating: 4.8,
      reviewCount: 203,
      specifications: {
        'Resolution': '24.2 MP',
        'ISO Range': '100-25600',
        'Video': '4K UHD',
      },
    ),
    Product(
      id: '5',
      name: 'Luxury Handbag',
      description: 'Elegant designer handbag crafted from premium materials. Perfect accessory for any sophisticated outfit.',
      price: 599.99,
      imageUrl: 'https://images.pexels.com/photos/1152077/pexels-photo-1152077.jpeg?auto=compress&cs=tinysrgb&w=500',
      category: 'Fashion',
      rating: 4.6,
      reviewCount: 94,
      colors: ['Black', 'Brown', 'Red', 'Navy'],
      specifications: {
        'Material': 'Premium Leather',
        'Dimensions': '30x25x15 cm',
        'Compartments': 'Multiple',
      },
    ),
    Product(
      id: '6',
      name: 'Gaming Laptop',
      description: 'High-performance gaming laptop with latest graphics card and processor. Perfect for gaming and professional work.',
      price: 1899.99,
      imageUrl: 'https://images.pexels.com/photos/18105/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=500',
      category: 'Electronics',
      rating: 4.4,
      reviewCount: 167,
      specifications: {
        'Processor': 'Intel i7-12700H',
        'Graphics': 'RTX 4060',
        'RAM': '16GB DDR5',
        'Storage': '1TB SSD',
      },
    ),
  ];

  Future<List<Product>> getAllProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _products;
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.where((p) => p.category == category).toList();
  }

  Future<Product?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products
        .where((p) =>
            p.name.toLowerCase().contains(query.toLowerCase()) ||
            p.description.toLowerCase().contains(query.toLowerCase()) ||
            p.category.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  List<String> getCategories() {
    return _products.map((p) => p.category).toSet().toList();
  }
}