import 'package:flutter/foundation.dart';
import 'package:sparepart/core/data/demo_data.dart';
import 'package:sparepart/features/parts/models/part_model.dart';

class PartsProvider with ChangeNotifier {
  List<Part> _parts = [];
  bool _isLoading = false;
  String? _error;

  List<Part> get parts => _parts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load demo parts
  Future<void> loadParts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));
      _parts = List.from(DemoData.demoParts);
      _error = null;
    } catch (e) {
      _error = 'Failed to load parts: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get part by ID
  Part? getPartById(String id) {
    try {
      return _parts.firstWhere((part) => part.id == id);
    } catch (e) {
      return null;
    }
  }

  // Filter parts by category
  List<Part> getPartsByCategory(String category) {
    return _parts.where((part) => part.category == category).toList();
  }

  // Search parts
  List<Part> searchParts(String query) {
    if (query.isEmpty) return [];
    final lowerCaseQuery = query.toLowerCase();
    return _parts.where((part) {
      return part.name.toLowerCase().contains(lowerCaseQuery) ||
          part.description.toLowerCase().contains(lowerCaseQuery) ||
          part.brand.toLowerCase().contains(lowerCaseQuery);
    }).toList();
  }
}
