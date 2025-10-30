import 'package:flutter/foundation.dart';
import 'package:sparepart/core/data/demo_data.dart';
import 'package:sparepart/features/cart/models/cart_item.dart';
import 'package:sparepart/features/parts/models/part_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CartProvider with ChangeNotifier {
  final SupabaseClient _supabaseClient;
  List<CartItem> _items = [];
  
  List<CartItem> get items => _items;
  double get totalAmount => _items.fold(0, (sum, item) => sum + (item.part.price * item.quantity));
  int get itemCount => _items.length;

  CartProvider(this._supabaseClient);

  // Load cart from Supabase
  Future<void> loadCart() async {
    try {
      final userId = _supabaseClient.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final response = await _supabaseClient
          .from('cart_items')
          .select('''
            id, quantity, 
            parts:part_id (*)
          ''')
          .eq('user_id', userId);

      _items = (response as List)
          .map((item) => CartItem(
                part: Part.fromJson(item['parts']),
                quantity: item['quantity'],
              ))
          .toList();

      notifyListeners();
    } catch (e) {
      print('Error loading cart: $e');
      rethrow;
    }
  }

  // Load demo data
  void loadDemoData() {
    _items = List.from(DemoData.demoCartItems);
    notifyListeners();
  }

  void addItem(Part part, {int quantity = 1}) {
    final existingIndex = _items.indexWhere((item) => item.part.id == part.id);
    
    if (existingIndex >= 0) {
      _items[existingIndex] = CartItem(
        part: part,
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      _items.add(CartItem(part: part, quantity: quantity));
    }
    
    notifyListeners();
  }

  void removeItem(String partId) {
    _items.removeWhere((item) => item.part.id == partId);
    notifyListeners();
  }

  void clear() {
    _items = [];
    notifyListeners();
  }
}
