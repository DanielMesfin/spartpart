import 'package:sparepart/features/cart/models/cart_item.dart';
import 'package:sparepart/features/garage/models/garage_model.dart';
import 'package:sparepart/features/parts/models/part_model.dart';
import 'package:sparepart/features/auth/models/user_model.dart';

class DemoData {
  // Demo user
  static final demoUser = UserModel(
    id: 'user_123',
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1234567890',
    address: '123 Auto St, Car City',
  );

  // Demo parts
  static final List<Part> demoParts = [
    Part(
      id: 'part_1',
      name: 'Brake Pads Set',
      description: 'High-performance brake pads for all weather conditions',
      price: 45.99,
      category: 'Brakes',
      brand: 'Brembo',
      compatibleWith: ['Honda', 'Toyota', 'Nissan'],
      imageUrl: 'https://example.com/brake_pads.jpg',
      inStock: true,
      rating: 4.7,
    ),
    Part(
      id: 'part_2',
      name: 'Oil Filter',
      description: 'Premium oil filter for extended engine life',
      price: 12.99,
      category: 'Engine',
      brand: 'Mann-Filter',
      compatibleWith: ['BMW', 'Mercedes', 'Audi'],
      imageUrl: 'https://example.com/oil_filter.jpg',
      inStock: true,
      rating: 4.5,
    ),
    // Add more demo parts as needed
  ];

  // Demo cart items
  static final List<CartItem> demoCartItems = [
    CartItem(
      part: demoParts[0],
      quantity: 2,
    ),
    CartItem(
      part: demoParts[1],
      quantity: 1,
    ),
  ];

  // Demo garage
  static final Garage demoGarage = Garage(
    id: 'garage_1',
    name: 'John\'s Garage',
    vehicles: [
      Vehicle(
        id: 'vehicle_1',
        make: 'Honda',
        model: 'Civic',
        year: 2020,
        licensePlate: 'ABC123',
        lastService: DateTime(2023, 10, 15),
        nextService: DateTime(2024, 1, 15),
      ),
    ],
  );
}
