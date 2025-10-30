import 'package:sparepart/features/parts/models/part_model.dart';

class CartItem {
  final Part part;
  int quantity;

  CartItem({
    required this.part,
    this.quantity = 1,
  });

  double get totalPrice => part.price * quantity;

  CartItem copyWith({
    Part? part,
    int? quantity,
  }) {
    return CartItem(
      part: part ?? this.part,
      quantity: quantity ?? this.quantity,
    );
  }
}
