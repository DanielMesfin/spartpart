import 'package:flutter/foundation.dart';
import 'package:sparepart/core/data/demo_data.dart';
import 'package:sparepart/features/garage/models/garage_model.dart';

class GarageProvider with ChangeNotifier {
  Garage? _garage;
  bool _isLoading = false;
  String? _error;

  Garage? get garage => _garage;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Vehicle>? get vehicles => _garage?.vehicles;

  // Load demo garage data
  Future<void> loadGarage() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));
      _garage = DemoData.demoGarage;
      _error = null;
    } catch (e) {
      _error = 'Failed to load garage: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add a new vehicle
  Future<void> addVehicle(Vehicle vehicle) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _garage?.vehicles.add(vehicle);
      _error = null;
    } catch (e) {
      _error = 'Failed to add vehicle: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Remove a vehicle
  Future<void> removeVehicle(String vehicleId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 300));
      _garage?.vehicles.removeWhere((v) => v.id == vehicleId);
      _error = null;
    } catch (e) {
      _error = 'Failed to remove vehicle: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update vehicle service info
  Future<void> updateVehicleService(String vehicleId, DateTime lastService, DateTime nextService) async {
    _isLoading = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(milliseconds: 400));
      final vehicleIndex = _garage?.vehicles.indexWhere((v) => v.id == vehicleId) ?? -1;
      if (vehicleIndex != -1) {
        final updatedVehicle = _garage!.vehicles[vehicleIndex].copyWith(
          lastService: lastService,
          nextService: nextService,
        );
        _garage!.vehicles[vehicleIndex] = updatedVehicle;
      }
      _error = null;
    } catch (e) {
      _error = 'Failed to update vehicle service: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
